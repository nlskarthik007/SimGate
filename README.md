# simgate

[![SimGate CI](https://img.shields.io/badge/CI-pending-lightgrey)](.github/workflows/simgate-ci.yml)

**simgate** is a ROS 2 differential-drive navigation stack wrapped in a headless CI safety exam with 60+ fault-injected scenarios. It combines `robot_localization` EKF state estimation, custom C++ PID and LQR Nav2 controller plugins, classical vs. learned planners (`DAgger` + `RecurrentPPO`), automated headless regression testing, and real-robot sim-to-real validation.

## KPI Results

| Metric | Target | Measured | Verification |
| --- | --- | --- | --- |
| Nominal success | >=95% | _TBD_ | _TBD_ |
| Fault-injected success | >=80% | _TBD_ | _TBD_ |
| EKF RMSE | <5cm / <2deg | _TBD_ | _TBD_ |
| Real-robot waypoint error | <10cm | _TBD_ | _TBD_ |
| Step overshoot | <10% | _TBD_ | _TBD_ |
| LQR vs PID tracking error | >=15% lower | _TBD_ | _TBD_ |
| Sim-to-real drop | <=15 pts | _TBD_ | _TBD_ |
| CI runtime / flakiness | <20m / <2% flaky | _TBD_ | _TBD_ |

## Demo

> Placeholder: add link to demo video / GIF here.

## Architecture

> Placeholder: add system architecture diagram here (sensors → EKF → planner/policy → PID/LQR controller → diff-drive robot, wrapped by headless CI fault-injection exam).

## Quickstart

Run the one-command headless exam (once implemented):

```bash
make demo
```
