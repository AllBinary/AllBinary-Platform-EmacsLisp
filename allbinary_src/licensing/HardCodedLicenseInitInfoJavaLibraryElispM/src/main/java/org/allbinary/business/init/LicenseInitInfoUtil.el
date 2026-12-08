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
;;;; package org.allbinary.business.init

(defclass LicenseInitInfoUtil (JObject)
  ((f_INITFILENAME :initform nil)
   (f_ABOUT :initform nil)
   (f_PRIVACY_POLICY :initform nil)
   (f_OFFICIAL_ALLBINARY_SERVICES_SERVER :initform nil)))

(defvar LicenseInitInfoUtil.jcell_instance :jnone)
(defun LicenseInitInfoUtil.jstatic_instance ()
  (when (eq LicenseInitInfoUtil.jcell_instance :jnone) (setq LicenseInitInfoUtil.jcell_instance nil) (setq LicenseInitInfoUtil.jcell_instance (LicenseInitInfoUtil.jnew_0)))
  LicenseInitInfoUtil.jcell_instance)
(defun LicenseInitInfoUtil.jset_instance (value) (setq LicenseInitInfoUtil.jcell_instance value))
(gv-define-simple-setter LicenseInitInfoUtil.jstatic_instance LicenseInitInfoUtil.jset_instance)

    
(defun LicenseInitInfoUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LicenseInitInfoUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_setFilePath_1) (cl-defgeneric jm_setFilePath_1 (this p1)))
(cl-defmethod jm_setFilePath_1 ((this LicenseInitInfoUtil) l_filePath)
  (let ()
    (cl-block jreturn nil)))

    
(defun LicenseInitInfoUtil.jnew_0 ()
  (let ((this (make-instance 'LicenseInitInfoUtil)))
    (LicenseInitInfoUtil.jinit_0 this)
    this))

(defun LicenseInitInfoUtil.jinit_0 (this)
    (setf (slot-value this 'f_INITFILENAME) "licenseinitdata.dat")
    (setf (slot-value this 'f_ABOUT) "about")
    (setf (slot-value this 'f_PRIVACY_POLICY) "privacy_policy")
    (setf (slot-value this 'f_OFFICIAL_ALLBINARY_SERVICES_SERVER) "https://services.allbinary.com/LicServ/serverssl.php")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_write_1) (cl-defgeneric jm_write_1 (this p1)))
(cl-defmethod jm_write_1 ((this LicenseInitInfoUtil) l_initData)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this LicenseInitInfoUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_readAgain_1 this 0)))))

    
(unless (fboundp 'jm_readAgain_1) (cl-defgeneric jm_readAgain_1 (this p1)))
(cl-defmethod jm_readAgain_1 ((this LicenseInitInfoUtil) l_initializeCounter)
  (let (l_licenseInitInfo)
    (cl-block jreturn
        (setf l_licenseInitInfo (LicenseInitInfo.jnew_0))
        (jm_clearServers_0 l_licenseInitInfo)
        (jm_addServer_1 l_licenseInitInfo (JR.lexicalField this 'f_OFFICIAL_ALLBINARY_SERVICES_SERVER))
        (cl-return-from jreturn l_licenseInitInfo))))


(JR.classPackage "LicenseInitInfoUtil" "org.allbinary.business.init")

