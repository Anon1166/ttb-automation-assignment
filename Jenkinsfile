pipeline {
    agent any

    parameters {
        string(name: 'ROBOT_TAGS', defaultValue: 'positive', description: 'Robot Framework tags to execute (e.g., positive, core-todo, settings)')
    }

    stages {
        stage('Checkout & Install') {
            steps {
                git url: 'https://github.com/Anon1166/ttb-automation-assignment.git', branch: 'main'
                
                bat 'pip install -r requirements.txt'
            }
        }
        
        stage('Run All Tests in Parallel') {
            parallel {
                stage('Run API Tests') {
                    steps {
                        echo "Running API tests..."
                        bat 'python api_tests/test_success_case.py'
                        bat 'python api_tests/test_not_found_case.py'
                    }
                }
                
                stage('Run Web UI Tests') {
                    steps {
                        echo "Running Web UI tests with tags: ${params.ROBOT_TAGS}"
                        bat "robot --include ${params.ROBOT_TAGS} --outputdir reports/web_results web_ui_tests/tests/"
                    }
                }
                
                stage('Run Mobile UI Tests') {
                    steps {
                        echo "Running Mobile UI tests with tags: ${params.ROBOT_TAGS}"
                        bat "robot --include ${params.ROBOT_TAGS} --outputdir reports/mobile_results mobile_ui_tests/tests/"
                    }
                }
            }
        }
    }
    
    post {
        always {
            stage('Publish Test Results') {
                steps {
                    archiveArtifacts artifacts: 'reports/**/*', allowEmptyArchive: true
                    
                    robot(
                        outputPath: 'reports/',
                        outputFileName: '**/output.xml',
                        merge: true
                    )
                }
            }
        }
    }
}