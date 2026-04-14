import java.sql.*;

public class Workflow2{
    
private Connection getMySQLConnection(String databaseName, String user, String password)
    {
        try
        {
            return DriverManager.getConnection("jdbc:mysql://localhost:3306/" + databaseName, user, password);
        } 
        catch (SQLException exception)
        {
            System.out.println("Failed to connect to the database" + exception.getMessage());
            return null;
        }
    }


    
    
public String CheckEmployee(String databaseName, String user, String pass, String customerName, long hour){
        
    Connection myConnection = getMySQLConnection(databaseName, user, pass);
    String[] employeees = new String[20];
    long[] times = new long[20];
    String[] soonest = new String[20];
    long time = hour * 360;
    try
        {
    CallableStatement employeeCall = myConnection.prepareCall("{Call GetEmployees()}");
    ResultSet employeeResult = employeeCall.executeQuery();

    int j = 0;
    while (employeeResult.next())
            {
                
                String currEmployee = employeeResult.getString("EmployeeName");

                long employeeTime = employeeResult.getTimestamp("StartTime").getTime();

                employeees[j] = currEmployee;
                times[j] = employeeTime;
            
                j++;
            }
            
    
        } catch (SQLException myException) {
            System.out.println("Failed to execute stored procedure:" + myException.getMessage());
        }
    
    int selected = getSoonest(times, time);
    return employeees[selected];

}

 public static int getSoonest(long[] array, long currentTime){
    long min = 100000;
    int employeeSelected = 500;
    for (int i = 1; i< array.length; i++){
        if (array[i] > currentTime){
            if(array[i] < min){
                min = array[i];
                employeeSelected = i;
            } 
        } 
    }
    return employeeSelected;
 }

}
