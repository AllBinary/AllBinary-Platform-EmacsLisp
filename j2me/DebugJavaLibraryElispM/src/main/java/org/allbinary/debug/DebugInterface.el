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
;;;; package org.allbinary.debug

(defclass DebugInterface (JObject)
  ())

(defun DebugInterface.jnew_0 ()
  (let ((this (make-instance 'DebugInterface)))
    (DebugInterface.jinit_0 this)
    this))

(defun DebugInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this DebugInterface))
  (JR.throw (JR.newException "AbstractMethodError" "start")))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this DebugInterface))
  (JR.throw (JR.newException "AbstractMethodError" "stop")))

    
(unless (fboundp 'jm_getStartTime_0) (cl-defgeneric jm_getStartTime_0 (this)))
(cl-defmethod jm_getStartTime_0 ((this DebugInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStartTime")))

    
(unless (fboundp 'jm_getMaxTime_0) (cl-defgeneric jm_getMaxTime_0 (this)))
(cl-defmethod jm_getMaxTime_0 ((this DebugInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxTime")))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this DebugInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isRunning")))


(JR.classPackage "DebugInterface" "org.allbinary.debug")

