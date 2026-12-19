using UnityEngine;

namespace GroznyRP
{
    [RequireComponent(typeof(Rigidbody))]
    public class GroznyRPVehicle : MonoBehaviour
    {
        public WheelCollider frontLeft;
        public WheelCollider frontRight;
        public WheelCollider rearLeft;
        public WheelCollider rearRight;

        public float motorForce = 1500f;
        public float brakeForce = 3000f;
        public float maxSteerAngle = 30f;

        private Rigidbody rb;

        private float gasInput;
        private float steerInput;
        private bool braking;

        private void Awake()
        {
            rb = GetComponent<Rigidbody>();
            rb.mass = 1400f;
            rb.centerOfMass = new Vector3(0f, -0.5f, 0f);
        }

        public void SetInput(float gas, float steer, bool brake)
        {
            gasInput = Mathf.Clamp(gas, -1f, 1f);
            steerInput = Mathf.Clamp(steer, -1f, 1f);
            braking = brake;
        }

        private void FixedUpdate()
        {
            if (frontLeft == null || frontRight == null ||
                rearLeft == null || rearRight == null)
                return;

            frontLeft.steerAngle = steerInput * maxSteerAngle;
            frontRight.steerAngle = steerInput * maxSteerAngle;

            rearLeft.motorTorque = gasInput * motorForce;
            rearRight.motorTorque = gasInput * motorForce;

            float brake = braking ? brakeForce : 0f;

            frontLeft.brakeTorque = brake;
            frontRight.brakeTorque = brake;
            rearLeft.brakeTorque = brake;
            rearRight.brakeTorque = brake;
        }
    }
}
