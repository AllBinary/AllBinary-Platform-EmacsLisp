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

(defclass PrintLicenseInitInfo (JObject)
  ())

(defvar PrintLicenseInitInfo.jcell_PATH :jnone)
(defun PrintLicenseInitInfo.jstatic_PATH ()
  (when (eq PrintLicenseInitInfo.jcell_PATH :jnone) (setq PrintLicenseInitInfo.jcell_PATH nil) (setq PrintLicenseInitInfo.jcell_PATH (JR.unescape "G:\\\\mnt\\\\bc\\\\mydev\\\\work\\\\allbinary_src\\\\licensing\\\\data\\\\")))
  PrintLicenseInitInfo.jcell_PATH)
(defun PrintLicenseInitInfo.jset_PATH (value) (setq PrintLicenseInitInfo.jcell_PATH value))
(gv-define-simple-setter PrintLicenseInitInfo.jstatic_PATH PrintLicenseInitInfo.jset_PATH)

    
(defun PrintLicenseInitInfo.jnew_1 (l_options)
  (let ((this (make-instance 'PrintLicenseInitInfo)))
    (PrintLicenseInitInfo.jinit_1 this l_options)
    this))

(defun PrintLicenseInitInfo.jinit_1 (this l_options)
  (let ()
    (cl-block jreturn
        (jm_setFilePath_1 (LicenseInitInfoUtil.jm_getInstance_0) (JR.concat (PrintLicenseInitInfo.jstatic_PATH) (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH)))))
  this)

    
(unless (fboundp 'jm_getLicenseInitInfo_0) (cl-defgeneric jm_getLicenseInitInfo_0 (this)))
(cl-defmethod jm_getLicenseInitInfo_0 ((this PrintLicenseInitInfo))
  (let (l_licenseInitInfoUtil)
    (cl-block jreturn
        (setf l_licenseInitInfoUtil (LicenseInitInfoUtil.jm_getInstance_0))
        (if (jm_isFile_1 (FileFactory.jm_getInstance_0) (jm_getFilePath_0 l_licenseInitInfoUtil))
            (progn
            (cl-return-from jreturn (jm_read_0 l_licenseInitInfoUtil)))
            (progn
            (JR.println (JR.concat "No Licence File at: " (jm_getFilePath_0 l_licenseInitInfoUtil)))
            (cl-return-from jreturn (LicenseInitInfo.jnew_0)))))))

    
(unless (fboundp 'jm_printInitInfo_0) (cl-defgeneric jm_printInitInfo_0 (this)))
(cl-defmethod jm_printInitInfo_0 ((this PrintLicenseInitInfo))
  (let (l_licenseInitInfo l_list l_size l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_licenseInitInfo (jm_getLicenseInitInfo_0 this))
            (JR.println (JR.concat "License ID: " (jm_getLicenseId_0 l_licenseInitInfo)))
            (setf l_list (jm_getServerList_0 l_licenseInitInfo))
            (setf l_size (jm_size_0 l_list))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (JR.println (JR.concat "Lic Serv: " (JR.str (jm_get_1 l_list l_index)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.print (JR.concat "Error: " (JR.str l_e)))
            (jm_printStackTrace_0 l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun PrintLicenseInitInfo.jm_main_1 (l_args)
  (let (l_initInfo)
    (cl-block jreturn
        (setf l_initInfo (PrintLicenseInitInfo.jnew_1 l_args))
        (jm_printInitInfo_0 l_initInfo))))


(JR.classPackage "PrintLicenseInitInfo" "org.allbinary.logic.system.security.licensing")

