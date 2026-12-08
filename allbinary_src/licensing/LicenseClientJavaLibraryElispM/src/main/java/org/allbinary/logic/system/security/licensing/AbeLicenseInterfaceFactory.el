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

(defclass AbeLicenseInterfaceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_time :initform 0)
   (f_check :initform nil)
   (f_checkPeriod :initform 0)
   (f_abeLicenseInterface :initform nil)))

(defvar AbeLicenseInterfaceFactory.jcell_SINGLETON :jnone)
(defun AbeLicenseInterfaceFactory.jstatic_SINGLETON ()
  (when (eq AbeLicenseInterfaceFactory.jcell_SINGLETON :jnone) (setq AbeLicenseInterfaceFactory.jcell_SINGLETON nil) (setq AbeLicenseInterfaceFactory.jcell_SINGLETON (AbeLicenseInterfaceFactory.jnew_0)))
  AbeLicenseInterfaceFactory.jcell_SINGLETON)
(defun AbeLicenseInterfaceFactory.jset_SINGLETON (value) (setq AbeLicenseInterfaceFactory.jcell_SINGLETON value))
(gv-define-simple-setter AbeLicenseInterfaceFactory.jstatic_SINGLETON AbeLicenseInterfaceFactory.jset_SINGLETON)

    
(defun AbeLicenseInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbeLicenseInterfaceFactory.jstatic_SINGLETON)))))

    
(defun AbeLicenseInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'AbeLicenseInterfaceFactory)))
    (AbeLicenseInterfaceFactory.jinit_0 this)
    this))

(defun AbeLicenseInterfaceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_time) 0)
    (setf (slot-value this 'f_check) nil)
    (setf (slot-value this 'f_checkPeriod) 36000000)
    (setf (slot-value this 'f_abeLicenseInterface) nil)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLicenseInstance_1) (cl-defgeneric jm_getLicenseInstance_1 (this p1)))
(cl-defmethod jm_getLicenseInstance_1 ((this AbeLicenseInterfaceFactory) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (if (jm_isTimeToGetKey_0 this)
            (progn
            (cl-return-from jreturn (jm_get_1 this l_abeClientInformation)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_abeLicenseInterface)))))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AbeLicenseInterfaceFactory) l_abeClientInformation)
  (let (l_licenseClient)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Getting Keys" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))
            (setf (JR.lexicalField this 'f_abeLicenseInterface) (AbeNoLicense.jm_getInstance_0))
            (setf l_licenseClient (AbeLicenseClient.jnew_0))
            (setf (JR.lexicalField this 'f_abeLicenseInterface) (jm_get_1 l_licenseClient l_abeClientInformation))
            (if (not (null (JR.lexicalField this 'f_abeLicenseInterface)))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Default Key: " (jm_getKey_1 (JR.lexicalField this 'f_abeLicenseInterface) (slot-value (AbeClientInformationData.jm_getInstance_0) 'f_KEY))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET))))
            (cl-return-from jreturn (JR.lexicalField this 'f_abeLicenseInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Licensing IO Error" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
            (JR.throw (LicensingException.jnew_1 "License Server Connection Error"))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Licensing Failure" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
            (JR.throw (LicensingException.jnew_1 (JR.concat "Unknown License Failure: " (JR.className this)))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isTimeToGetKey_0) (cl-defgeneric jm_isTimeToGetKey_0 (this)))
(cl-defmethod jm_isTimeToGetKey_0 ((this AbeLicenseInterfaceFactory))
  (let (l_calendar l_currentTime)
    (cl-block jreturn
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_currentTime (jm_getTimeInMillis_0 l_calendar))
        (if (or (or (or (or (null (JR.lexicalField this 'f_abeLicenseInterface)) (eq (JR.lexicalField this 'f_abeLicenseInterface) (AbeNoLicense.jm_getInstance_0))) (not (jm_hasKey_0 (JR.lexicalField this 'f_abeLicenseInterface)))) (jm_isCheck_0 this)) (> (JR.i64 (- l_currentTime (JR.i64 (JR.lexicalField this 'f_checkPeriod)))) (JR.lexicalField this 'f_time)))
            (progn
            (setf (JR.lexicalField this 'f_abeLicenseInterface) nil)
            (setf (JR.lexicalField this 'f_time) l_currentTime)
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_setCheck_1) (cl-defgeneric jm_setCheck_1 (this p1)))
(cl-defmethod jm_setCheck_1 ((this AbeLicenseInterfaceFactory) l_check)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_check) l_check))))

    
(unless (fboundp 'jm_isCheck_0) (cl-defgeneric jm_isCheck_0 (this)))
(cl-defmethod jm_isCheck_0 ((this AbeLicenseInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_check)))))


(JR.classPackage "AbeLicenseInterfaceFactory" "org.allbinary.logic.system.security.licensing")

