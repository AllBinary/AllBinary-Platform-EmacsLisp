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
;;;; package org.allbinary.logic.util.event.handler

(defclass BasicCompositeEventHandlerInterface (JObject)
  ())

(defun BasicCompositeEventHandlerInterface.jnew_0 ()
  (let ((this (make-instance 'BasicCompositeEventHandlerInterface)))
    (BasicCompositeEventHandlerInterface.jinit_0 this)
    this))

(defun BasicCompositeEventHandlerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getEventHandler_0) (cl-defgeneric jm_getEventHandler_0 (this)))
(cl-defmethod jm_getEventHandler_0 ((this BasicCompositeEventHandlerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEventHandler")))

    
(unless (fboundp 'jm_setEventHandler_1) (cl-defgeneric jm_setEventHandler_1 (this p1)))
(cl-defmethod jm_setEventHandler_1 ((this BasicCompositeEventHandlerInterface) l_basicEventHandlerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setEventHandler")))


(JR.classPackage "BasicCompositeEventHandlerInterface" "org.allbinary.logic.util.event.handler")

