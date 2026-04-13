package java_work;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class job {
    private int    id;
    private String title;
//    private int    departmentId;
//    private String departmentName;
    private String location;
    private String jobType;
    private String status;
//    private String postedDate;
    
}