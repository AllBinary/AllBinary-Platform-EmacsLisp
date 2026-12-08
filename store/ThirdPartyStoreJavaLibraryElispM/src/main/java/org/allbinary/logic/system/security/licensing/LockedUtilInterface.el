;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass LockedUtilInterface (JObject)
  ())

(defun LockedUtilInterface.jnew_0 ()
  (let ((this (make-instance 'LockedUtilInterface)))
    (LockedUtilInterface.jinit_0 this)
    this))

(defun LockedUtilInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isLocked_0) (cl-defgeneric jm_isLocked_0 (this)))
(cl-defmethod jm_isLocked_0 ((this LockedUtilInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isLocked")))

    
(unless (fboundp 'jm_isLockedFeature_1) (cl-defgeneric jm_isLockedFeature_1 (this p1)))
(cl-defmethod jm_isLockedFeature_1 ((this LockedUtilInterface) l_lockableFeatrue)
  (JR.throw (JR.newException "AbstractMethodError" "isLockedFeature")))


(JR.classPackage "LockedUtilInterface" "org.allbinary.logic.system.security.licensing")

