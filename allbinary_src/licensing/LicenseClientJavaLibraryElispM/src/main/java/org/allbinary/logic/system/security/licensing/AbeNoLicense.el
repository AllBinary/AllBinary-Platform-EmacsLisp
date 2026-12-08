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

(defclass AbeNoLicense (JObject)
  ((f_serverVector :initform nil)))

(JR.registerInterfaces (quote AbeNoLicense) (quote (AbeLicenseInterface )))

(defvar AbeNoLicense.jcell_abeNoLicense :jnone)
(defun AbeNoLicense.jstatic_abeNoLicense ()
  (when (eq AbeNoLicense.jcell_abeNoLicense :jnone) (setq AbeNoLicense.jcell_abeNoLicense nil) (setq AbeNoLicense.jcell_abeNoLicense (AbeNoLicense.jnew_0)))
  AbeNoLicense.jcell_abeNoLicense)
(defun AbeNoLicense.jset_abeNoLicense (value) (setq AbeNoLicense.jcell_abeNoLicense value))
(gv-define-simple-setter AbeNoLicense.jstatic_abeNoLicense AbeNoLicense.jset_abeNoLicense)

    
(defun AbeNoLicense.jnew_0 ()
  (let ((this (make-instance 'AbeNoLicense)))
    (AbeNoLicense.jinit_0 this)
    this))

(defun AbeNoLicense.jinit_0 (this)
    (setf (slot-value this 'f_serverVector) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AbeNoLicense.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbeNoLicense.jstatic_abeNoLicense)))))

    
(unless (fboundp 'jm_hasKey_0) (cl-defgeneric jm_hasKey_0 (this)))
(cl-defmethod jm_hasKey_0 ((this AbeNoLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getKey_1) (cl-defgeneric jm_getKey_1 (this p1)))
(cl-defmethod jm_getKey_1 ((this AbeNoLicense) l_keyName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getLicenseId_0) (cl-defgeneric jm_getLicenseId_0 (this)))
(cl-defmethod jm_getLicenseId_0 ((this AbeNoLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getSpecial_0) (cl-defgeneric jm_getSpecial_0 (this)))
(cl-defmethod jm_getSpecial_0 ((this AbeNoLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getServers_0) (cl-defgeneric jm_getServers_0 (this)))
(cl-defmethod jm_getServers_0 ((this AbeNoLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_serverVector)))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this AbeNoLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getLicenseType_0) (cl-defgeneric jm_getLicenseType_0 (this)))
(cl-defmethod jm_getLicenseType_0 ((this AbeNoLicense))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (LicenseTypeFactory.jm_getInstance_0) 'f_UNKNOWN)))))
(JR.inheritStatics "AbeNoLicense" "AbeLicenseInterface")


(JR.classPackage "AbeNoLicense" "org.allbinary.logic.system.security.licensing")

