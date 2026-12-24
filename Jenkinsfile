pipeline{
    stages{
        stage('Docker build'){
            ssh '''
                ssh -i "kin.pem" ubuntu@ec2-3-106-220-139.ap-southeast-2.compute.amazonaws.com '''
                    docker build -t akankshrakesh/nodeapp .
                '''
            '''
        }
        stage('Docker run'){
            ssh '''
                ssh -i "kin.pem" ubuntu@ec2-3-106-220-139.ap-southeast-2.compute.amazonaws.com '''
                    docker run --name node akankshrakesh/nodeapp
                '''
            '''
        }
    }
}