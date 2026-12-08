;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.system.security.licensing

(defclass LicenseClientAndServerTest (JObject)
  ((f_logUtil :initform nil)
   (f_vector :initform nil)))

    
(defun LicenseClientAndServerTest.jnew_1 (l_options)
  (let ((this (make-instance 'LicenseClientAndServerTest)))
    (LicenseClientAndServerTest.jinit_1 this l_options)
    this))

(defun LicenseClientAndServerTest.jinit_1 (this l_options)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_vector) (BasicArrayListD.jnew_0))
  (let (l_index l_file l_reader l_lineNumberReader)
    (cl-block jreturn
        (jm_setFilePath_1 (LicenseInitInfoUtil.jm_getInstance_0) (JR.concat (PrintLicenseInitInfo.jstatic_PATH) (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH)))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index (length l_options))
                (cl-block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_vector) (aref l_options l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (< (length l_options) 2)
            (progn
            (setf l_file (File.jnew_1 (JR.concat (PrintLicenseInitInfo.jstatic_PATH) "testlicenseservers.txt")))
            (setf l_reader (FileReader.jnew_1 l_file))
            (setf l_lineNumberReader (LineNumberReader.jnew_1 l_reader))
            (cl-block jbreak (while (jm_ready_0 l_lineNumberReader)
                    (cl-block jcontinue
                (jm_add_1 (JR.lexicalField this 'f_vector) (jm_readLine_0 l_lineNumberReader)))))))))
  this)

    
(unless (fboundp 'jm_test_0) (cl-defgeneric jm_test_0 (this)))
(cl-defmethod jm_test_0 ((this LicenseClientAndServerTest))
  (let (l_stringBuffer l_list l_TESTING l_PROCESSING l_END l_RESULT l_size l_serverName l_licenseInitInfo l_abeClientInformation l_xmlRpcAbeLicenseClient l_abeLicenseInterface l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (condition-case jcaught (progn
            (setf l_list (BasicArrayListD.jnew_0))
            (setf l_TESTING "Testing with new licence:<br/>")
            (setf l_PROCESSING "Processing: <br/>")
            (setf l_END "<br/>End<br/>")
            (setf l_RESULT "Test Result: ")
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_vector)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer l_TESTING)
                (setf l_serverName (jm_get_1 (JR.lexicalField this 'f_vector) l_index))
                (condition-case jcaught (progn
                    (setf l_licenseInitInfo (LicenseInitInfo.jnew_0))
                    (jm_addServer_1 l_licenseInitInfo l_serverName)
                    (jm_write_1 (LicenseInitInfoUtil.jm_getInstance_0) l_licenseInitInfo)
                    (setf l_abeClientInformation (AbeClientInformationInterfaceFactory.jm_getInstance_0))
                    (setf l_xmlRpcAbeLicenseClient (XmlRpcAbeLicenseRetrievalClient.jnew_1 l_abeClientInformation))
                    (setf l_abeLicenseInterface (jm_get_1 l_xmlRpcAbeLicenseClient nil))
                    (if (not (null l_abeLicenseInterface))
                        (progn
                        (jm_append_1 l_stringBuffer l_PROCESSING)
                        (jm_append_1 l_stringBuffer (jm_toString_0 l_abeLicenseInterface))))
                    (jm_append_1 l_stringBuffer l_END)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat l_RESULT (jm_toString_0 l_stringBuffer)) this "test")
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_add_1 l_list l_serverName)
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Test Error: " (jm_toString_0 l_stringBuffer)) this "test" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Total Servers Failed: " (JR.str (jm_size_0 l_list))) " Failed Servers: ") (jm_toString_0 l_list)) this "test")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Test Error: " (jm_toString_0 l_stringBuffer)) this "test" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun LicenseClientAndServerTest.jm_main_1 (l_args)
  (let (l_licensingTest l_logUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_licensingTest (LicenseClientAndServerTest.jnew_1 l_args))
            (jm_test_0 l_licensingTest)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value (CommonStrings.jm_getInstance_0) 'f_EXCEPTION) "main()" "main()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "LicenseClientAndServerTest" "org.allbinary.logic.system.security.licensing")

