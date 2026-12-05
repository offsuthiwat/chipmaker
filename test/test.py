import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

@cocotb.test()
async def test_project(dut):
    dut._log.info("Start Servo Controller Test")

    # สร้างสัญญาณนาฬิกา 1 MHz (คาบ 1 us)
    clock = Clock(dut.clk, 1, units="us")
    cocotb.start_soon(clock.start())

    # Reset ชิป
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1

    # ทดสอบมุม 0 องศา (ui_in = 0 -> พัลส์ยาว 1,000 us)
    await ClockCycles(dut.clk, 500)
    assert (dut.uo_out.value.integer & 1) == 1, "PWM should be HIGH at 500us"

    await ClockCycles(dut.clk, 600) # รวมเป็น 1,100 us (เกิน 1,000 us แล้ว)
    assert (dut.uo_out.value.integer & 1) == 0, "PWM should be LOW at 1100us"

    dut._log.info("Servo PWM test passed!")
