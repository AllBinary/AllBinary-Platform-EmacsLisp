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

(defclass BasicEventHandlerInterface (JObject)
  ())

(defun BasicEventHandlerInterface.jnew_0 ()
  (let ((this (make-instance 'BasicEventHandlerInterface)))
    (BasicEventHandlerInterface.jinit_0 this)
    this))

(defun BasicEventHandlerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_addListenerInterface_1) (cl-defgeneric jm_addListenerInterface_1 (this p1)))
(cl-defmethod jm_addListenerInterface_1 ((this BasicEventHandlerInterface) l_eventListenerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "addListenerInterface")))

    
(unless (fboundp 'jm_addListeners_1) (cl-defgeneric jm_addListeners_1 (this p1)))
(cl-defmethod jm_addListeners_1 ((this BasicEventHandlerInterface) l_basicArrayList)
  (JR.throw (JR.newException "AbstractMethodError" "addListeners")))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this BasicEventHandlerInterface) l_eventObject)
  (JR.throw (JR.newException "AbstractMethodError" "fireEvent")))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this BasicEventHandlerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "removeAllListeners")))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this BasicEventHandlerInterface) l_eventListenerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "removeListener")))


(JR.classPackage "BasicEventHandlerInterface" "org.allbinary.logic.util.event.handler")

