from openpyxl import load_workbook, Workbook
class ExcelHelper_ST:
 
    def read_test_data(self, file_path):
        wb = load_workbook(file_path)
        ws = wb.worksheets[0]
 
        data = []
 
        for row in ws.iter_rows(min_row=2, values_only=True):
            testcase = row[0]
            serial = row[1]
            input_query_lang=row[2]
            if testcase is not None:
                input_tc=str(serial)+" "+input_query_lang
                data.append((testcase, input_tc))
            else:
                break
        return data
 
    def yes_no_detection(self,s:str):
 
        if 'yes' and "no" in [i.lower() for i in s.split()]:
            return True
        else:
            return False
 
   
    def write_result(self, file_path, testcase, input_query, response):
 
        try:
            wb = load_workbook(file_path)
            ws = wb.active
 
        except:
            wb = Workbook()
            ws = wb.active
 
            ws.append(
                ["TestCaseID", "InputQuery", "ChatbotResponse"]
            )
 
        ws.append([testcase, input_query, response])
 
        wb.save(file_path)