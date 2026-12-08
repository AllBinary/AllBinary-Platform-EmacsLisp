;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.view

(defclass EmulatorViewInterface (JObject)
  ())

(defun EmulatorViewInterface.jnew_0 ()
  (let ((this (make-instance 'EmulatorViewInterface)))
    (EmulatorViewInterface.jinit_0 this)
    this))

(defun EmulatorViewInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setMidlet_1) (cl-defgeneric jm_setMidlet_1 (this p1)))
(cl-defmethod jm_setMidlet_1 ((this EmulatorViewInterface) l_midlet)
  (JR.throw (JR.newException "AbstractMethodError" "setMidlet")))

    
(unless (fboundp 'jm_onEmulatorInitComplete_1) (cl-defgeneric jm_onEmulatorInitComplete_1 (this p1)))
(cl-defmethod jm_onEmulatorInitComplete_1 ((this EmulatorViewInterface) l_midletActivity)
  (JR.throw (JR.newException "AbstractMethodError" "onEmulatorInitComplete")))

    
(unless (fboundp 'jm_onSetDisplayable_1) (cl-defgeneric jm_onSetDisplayable_1 (this p1)))
(cl-defmethod jm_onSetDisplayable_1 ((this EmulatorViewInterface) l_displayable)
  (JR.throw (JR.newException "AbstractMethodError" "onSetDisplayable")))


(JR.classPackage "EmulatorViewInterface" "org.allbinary.view")

