
studentDir="/home/techzone/Student"
labsDir="/home/techzone/Student/labs"
AMAMigrationPlanDir="/home/techzone/Student/labs/wca/modresorts-bob-AMA-MoRE"
gitRepo="https://github.com/LarsBesselmann/WCA-EJA-GettingStarted.git /home/techzone/Student/labs/wca"
gitRepoForAMAMigrationPlan="https://github.com/IBMTechSales/modresorts-bob-AMA-MoRE"

echo "======================="
echo "Cleanup old $studentDir directory" 
echo "cd ~"
echo "rm -rf $studentDir"
echo "======================="
cd ~
rm -rf $studentDir
sleep 2 




echo "======================="
echo Create the directory: $labsDir
echo "mkdir -p $labsDir"
echo "======================="
mkdir -p $labsDir
sleep 2
echo ""

echo "======================="
echo "clone the project git repo: $gitRepo" 
echo "git clone https://github.com/LarsBesselmann/WCA-EJA-GettingStarted.git /home/techzone/Student/labs/wca"
echo "======================="
sleep 2
echo ""
git clone https://github.com/LarsBesselmann/WCA-EJA-GettingStarted.git /home/techzone/Student/labs/wca
sleep 2
echo ""

echo "======================="
echo "change to the labs directory"
echo "cd /home/techzone/Student/labs/wca"
echo "======================="
cd $labsDir/wca
pwd
sleep 2
echo ""


echo "======================="
echo "move the modreorsts zip file from the labs directory to ~/software"
echo "mv modresorts*.zip ~/software"
echo "======================="
mv modresorts*.zip ~/software
sleep 2 
echo ""

echo "======================="
echo "run the modresorts_demo_setup.sh that Lars included in the repo"
echo ". modresorts_demo_setup.sh"
echo "======================="
. modresorts_demo_setup.sh
sleep 2
echo ""

echo "======================="
echo "run the nvm clean command"
echo "mvn clean"
echo "======================="
sleep 2
mvn clean

echo "======================="
echo "run nmv command to install the WAS dependancy - only needed for MoRE demo" 
echo "mvn install:install-file -Dfile=./was_dependency/was_public.jar -DpomFile=./was_dependency/was_public-9.0.0.pom"
echo "======================="
mvn install:install-file -Dfile=./was_dependency/was_public.jar -DpomFile=./was_dependency/was_public-9.0.0.pom
sleep 3 
echo ""

echo "======================="
echo "run the mvn package command"
echo "mvn package"
echo "======================="
mvn package
sleep 2



echo "======================="
echo "clone the git repo for AMA Modresorts migration plan $gitRepoForAMAMigrationPlan" 
echo "git clone $gitRepoForAMAMigrationPlan $AMAMigrationPlanDir"
echo "======================="
sleep 2
echo ""
git clone $gitRepoForAMAMigrationPlan $AMAMigrationPlanDir
sleep 2
echo ""

echo ""
echo ""
echo "======================="
echo "setupDemo.sh complete"
echo "======================="
echo ""
