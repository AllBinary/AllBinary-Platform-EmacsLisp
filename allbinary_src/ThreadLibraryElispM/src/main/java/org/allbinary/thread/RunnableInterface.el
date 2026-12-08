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
;;;; package org.allbinary.thread

(defclass RunnableInterface (JObject)
  ())

(JR.registerInterfaces (quote RunnableInterface) (quote (Runnable )))

(defun RunnableInterface.jnew_0 ()
  (let ((this (make-instance 'RunnableInterface)))
    (RunnableInterface.jinit_0 this)
    this))

(defun RunnableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this RunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isRunning")))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this RunnableInterface) l_isRunning)
  (JR.throw (JR.newException "AbstractMethodError" "setRunning")))

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this RunnableInterface) l_thread)
  (JR.throw (JR.newException "AbstractMethodError" "setThread")))
(JR.inheritStatics "RunnableInterface" "Runnable")


(JR.classPackage "RunnableInterface" "org.allbinary.thread")

