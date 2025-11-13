# Builds the usbrelay binary using docker. Docker needs to be installed for this to work.

IMAGE_NAME='usbrelay'
IMAGE_TAG='v2'

# Build the docker image.
 docker build -t $IMAGE_NAME:$IMAGE_TAG .

# build the usbrelay source inside the container.
 docker run --rm -v "$PWD":/build -w /build $IMAGE_NAME:$IMAGE_TAG make 

# Give file ownership back to the host user:group.
# chown -R $USER:$USER usbrelay libusbrelay.so libusbrelay_py.so build/
