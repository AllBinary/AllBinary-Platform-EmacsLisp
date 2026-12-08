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
;;;; package org.allbinary.logic.system.os

(defclass OperatingSystemInterface (JObject)
  ())

(defun OperatingSystemInterface.jnew_0 ()
  (let ((this (make-instance 'OperatingSystemInterface)))
    (OperatingSystemInterface.jinit_0 this)
    this))

(defun OperatingSystemInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getVersion_0) (cl-defgeneric jm_getVersion_0 (this)))
(cl-defmethod jm_getVersion_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getVersion")))

    
(unless (fboundp 'jm_getArch_0) (cl-defgeneric jm_getArch_0 (this)))
(cl-defmethod jm_getArch_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getArch")))

    
(unless (fboundp 'jm_getCharacterSet_0) (cl-defgeneric jm_getCharacterSet_0 (this)))
(cl-defmethod jm_getCharacterSet_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCharacterSet")))

    
(unless (fboundp 'jm_isOverScan_0) (cl-defgeneric jm_isOverScan_0 (this)))
(cl-defmethod jm_isOverScan_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isOverScan")))

    
(unless (fboundp 'jm_getOverScanXPercent_0) (cl-defgeneric jm_getOverScanXPercent_0 (this)))
(cl-defmethod jm_getOverScanXPercent_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOverScanXPercent")))

    
(unless (fboundp 'jm_getOverScanYPercent_0) (cl-defgeneric jm_getOverScanYPercent_0 (this)))
(cl-defmethod jm_getOverScanYPercent_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOverScanYPercent")))

    
(unless (fboundp 'jm_isScalable_0) (cl-defgeneric jm_isScalable_0 (this)))
(cl-defmethod jm_isScalable_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isScalable")))

    
(unless (fboundp 'jm_isAutoHide_0) (cl-defgeneric jm_isAutoHide_0 (this)))
(cl-defmethod jm_isAutoHide_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isAutoHide")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this OperatingSystemInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))


(JR.classPackage "OperatingSystemInterface" "org.allbinary.logic.system.os")

