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

(defclass SetLicenseInitInfo (JObject)
  ((f_vector :initform nil)))

(defvar SetLicenseInitInfo.jcell_stdinput :jnone)
(defun SetLicenseInitInfo.jstatic_stdinput ()
  (when (eq SetLicenseInitInfo.jcell_stdinput :jnone) (setq SetLicenseInitInfo.jcell_stdinput nil) (setq SetLicenseInitInfo.jcell_stdinput (BufferedReader.jnew_1 (InputStreamReader.jnew_1 (System.jstatic_in)))))
  SetLicenseInitInfo.jcell_stdinput)
(defun SetLicenseInitInfo.jset_stdinput (value) (setq SetLicenseInitInfo.jcell_stdinput value))
(gv-define-simple-setter SetLicenseInitInfo.jstatic_stdinput SetLicenseInitInfo.jset_stdinput)

    
(defun SetLicenseInitInfo.jnew_1 (l_options)
  (let ((this (make-instance 'SetLicenseInitInfo)))
    (SetLicenseInitInfo.jinit_1 this l_options)
    this))

(defun SetLicenseInitInfo.jinit_1 (this l_options)
    (setf (slot-value this 'f_vector) (BasicArrayListD.jnew_0))
  (let (l_index)
    (cl-block jreturn
        (jm_setFilePath_1 (LicenseInitInfoUtil.jm_getInstance_0) (JR.concat (PrintLicenseInitInfo.jstatic_PATH) (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH)))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index (length l_options))
                (cl-block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_vector) (aref l_options l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_getLicenseInitInfo_0) (cl-defgeneric jm_getLicenseInitInfo_0 (this)))
(cl-defmethod jm_getLicenseInitInfo_0 ((this SetLicenseInitInfo))
  (let (l_licenseInitInfoUtil)
    (cl-block jreturn
        (setf l_licenseInitInfoUtil (LicenseInitInfoUtil.jm_getInstance_0))
        (if (jm_isFile_1 (FileFactory.jm_getInstance_0) (slot-value l_licenseInitInfoUtil 'f_INITFILENAME))
            (progn
            (cl-return-from jreturn (jm_read_0 l_licenseInitInfoUtil)))
            (progn
            (cl-return-from jreturn (LicenseInitInfo.jnew_0)))))))

    
(unless (fboundp 'jm_createNewLicenseInitInfo_1) (cl-defgeneric jm_createNewLicenseInitInfo_1 (this p1)))
(cl-defmethod jm_createNewLicenseInitInfo_1 ((this SetLicenseInitInfo) l_licenceServerVector)
  (let (l_licenseInitInfo l_file l_reader l_lineNumberReader)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (null l_licenceServerVector)
                (progn
                (JR.throw (JR.newException "Exception" "null BasicArrayList Passed - Just Make Empty if you want"))))
            (setf l_licenseInitInfo (jm_getLicenseInitInfo_0 this))
            (JR.println "License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
            (jm_clearServers_0 l_licenseInitInfo)
            (setf l_file (File.jnew_1 (JR.concat (PrintLicenseInitInfo.jstatic_PATH) "licenseservers.txt")))
            (setf l_reader (FileReader.jnew_1 l_file))
            (setf l_lineNumberReader (LineNumberReader.jnew_1 l_reader))
            (cl-block jbreak (while (jm_ready_0 l_lineNumberReader)
                    (cl-block jcontinue
                (jm_addServer_1 l_licenseInitInfo (jm_readLine_0 l_lineNumberReader)))))
            (jm_write_1 (LicenseInitInfoUtil.jm_getInstance_0) l_licenseInitInfo)
            (jm_read_0 (LicenseInitInfoUtil.jm_getInstance_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.print (JR.concat "Error: " (JR.str l_e)))
            (jm_printStackTrace_0 l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun SetLicenseInitInfo.jm_main_1 (l_args)
  (let (l_initInfo)
    (cl-block jreturn
        (setf l_initInfo (SetLicenseInitInfo.jnew_1 l_args))
        (jm_createNewLicenseInitInfo_1 l_initInfo (BasicArrayListD.jnew_0)))))


(JR.classPackage "SetLicenseInitInfo" "org.allbinary.logic.system.security.licensing")

