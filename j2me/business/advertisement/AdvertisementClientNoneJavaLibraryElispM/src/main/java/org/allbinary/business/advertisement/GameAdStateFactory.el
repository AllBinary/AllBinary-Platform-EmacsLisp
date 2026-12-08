;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.business.advertisement

(defclass GameAdStateFactory (JObject)
  ((f_gameAdStateArray :initform nil)
   (f_gameAdState :initform nil)))

(JR.registerInterfaces (quote GameAdStateFactory) (quote (GameAdStateFactoryInterface )))

(defvar GameAdStateFactory.jcell_instance :jnone)
(defun GameAdStateFactory.jstatic_instance ()
  (when (eq GameAdStateFactory.jcell_instance :jnone) (setq GameAdStateFactory.jcell_instance nil) (setq GameAdStateFactory.jcell_instance (GameAdStateFactory.jnew_0)))
  GameAdStateFactory.jcell_instance)
(defun GameAdStateFactory.jset_instance (value) (setq GameAdStateFactory.jcell_instance value))
(gv-define-simple-setter GameAdStateFactory.jstatic_instance GameAdStateFactory.jset_instance)

(defun GameAdStateFactory.jnew_0 ()
  (let ((this (make-instance 'GameAdStateFactory)))
    (GameAdStateFactory.jinit_0 this)
    this))

(defun GameAdStateFactory.jinit_0 (this)
    (setf (slot-value this 'f_gameAdStateArray) (vector (GameAdState.jnew_1 (AppNameLicensingAdConfiguration.jnew_0))))
    (setf (slot-value this 'f_gameAdState) (aref (JR.lexicalField this 'f_gameAdStateArray) 0))
  this)

    
(defun GameAdStateFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameAdStateFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getCurrentInstance_0) (cl-defgeneric jm_getCurrentInstance_0 (this)))
(cl-defmethod jm_getCurrentInstance_0 ((this GameAdStateFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameAdState)))))

    
(unless (fboundp 'jm_getInstanceForApp_1) (cl-defgeneric jm_getInstanceForApp_1 (this p1)))
(cl-defmethod jm_getInstanceForApp_1 ((this GameAdStateFactory) l_softwareInformation)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameAdState) (aref (JR.lexicalField this 'f_gameAdStateArray) 0))
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_gameAdStateArray) 0)))))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this GameAdStateFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "GameAdStateFactory" "GameAdStateFactoryInterface")


(JR.classPackage "GameAdStateFactory" "org.allbinary.business.advertisement")

