set -e
R=$PWD/reels/voice
cd /tmp/seed-vc
for f in $R/in/src_*.wav; do
  n=$(basename $f .wav)
  for steps in ${STEPS:-30}; do
    python inference.py --source $f --target $R/in/ref.wav --output /tmp/out_$n --diffusion-steps $steps \
      --length-adjust 1.0 --inference-cfg-rate 0.7 --f0-condition False --fp16 False
  done
  ls /tmp/out_$n
  cp /tmp/out_$n/*.wav $R/out/${n}_vc.wav
done
