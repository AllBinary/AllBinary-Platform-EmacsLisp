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

(defclass AbeLicenseInterface (JObject)
  ())

(defun AbeLicenseInterface.jnew_0 ()
  (let ((this (make-instance 'AbeLicenseInterface)))
    (AbeLicenseInterface.jinit_0 this)
    this))

(defun AbeLicenseInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_hasKey_0) (cl-defgeneric jm_hasKey_0 (this)))
(cl-defmethod jm_hasKey_0 ((this AbeLicenseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "hasKey")))

    
(unless (fboundp 'jm_getKey_1) (cl-defgeneric jm_getKey_1 (this p1)))
(cl-defmethod jm_getKey_1 ((this AbeLicenseInterface) l_keyName)
  (JR.throw (JR.newException "AbstractMethodError" "getKey")))

    
(unless (fboundp 'jm_getLicenseId_0) (cl-defgeneric jm_getLicenseId_0 (this)))
(cl-defmethod jm_getLicenseId_0 ((this AbeLicenseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLicenseId")))

    
(unless (fboundp 'jm_getServers_0) (cl-defgeneric jm_getServers_0 (this)))
(cl-defmethod jm_getServers_0 ((this AbeLicenseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getServers")))

    
(unless (fboundp 'jm_getSpecial_0) (cl-defgeneric jm_getSpecial_0 (this)))
(cl-defmethod jm_getSpecial_0 ((this AbeLicenseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial")))

    
(unless (fboundp 'jm_getLicenseType_0) (cl-defgeneric jm_getLicenseType_0 (this)))
(cl-defmethod jm_getLicenseType_0 ((this AbeLicenseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLicenseType")))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this AbeLicenseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isValid")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AbeLicenseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))


(JR.classPackage "AbeLicenseInterface" "org.allbinary.logic.system.security.licensing")

