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
;;;; package org.allbinary.game.input

(defclass PlatformKeyFactory (JObject)
  ())

(defvar PlatformKeyFactory.jcell_instance :jnone)
(defun PlatformKeyFactory.jstatic_instance ()
  (when (eq PlatformKeyFactory.jcell_instance :jnone) (setq PlatformKeyFactory.jcell_instance nil) (setq PlatformKeyFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  PlatformKeyFactory.jcell_instance)
(defun PlatformKeyFactory.jset_instance (value) (setq PlatformKeyFactory.jcell_instance value))
(gv-define-simple-setter PlatformKeyFactory.jstatic_instance PlatformKeyFactory.jset_instance)

(defun PlatformKeyFactory.jnew_0 ()
  (let ((this (make-instance 'PlatformKeyFactory)))
    (PlatformKeyFactory.jinit_0 this)
    this))

(defun PlatformKeyFactory.jinit_0 (this)
  this)

    
(defun PlatformKeyFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (PlatformKeyFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (PlatformKeyFactory.jstatic_instance) (PlatformKeyFactory.jnew_0))))
        (cl-return-from jreturn (PlatformKeyFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getString_1) (cl-defgeneric jm_getString_1 (this p1)))
(cl-defmethod jm_getString_1 ((this PlatformKeyFactory) l_keyCode)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (J2MEGameKey.jm_getString_1 l_keyCode)))))

    
(unless (fboundp 'jm_isSubmission_1) (cl-defgeneric jm_isSubmission_1 (this p1)))
(cl-defmethod jm_isSubmission_1 ((this PlatformKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isSubmission_1 (J2MEKeyFactory.jm_getInstance_0) l_input)))))

    
(unless (fboundp 'jm_isDelete_1) (cl-defgeneric jm_isDelete_1 (this p1)))
(cl-defmethod jm_isDelete_1 ((this PlatformKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isDelete_1 (J2MEKeyFactory.jm_getInstance_0) l_input)))))

    
(unless (fboundp 'jm_isBackSpace_1) (cl-defgeneric jm_isBackSpace_1 (this p1)))
(cl-defmethod jm_isBackSpace_1 ((this PlatformKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isBackSpace_1 (J2MEKeyFactory.jm_getInstance_0) l_input)))))

    
(unless (fboundp 'jm_isLeft_1) (cl-defgeneric jm_isLeft_1 (this p1)))
(cl-defmethod jm_isLeft_1 ((this PlatformKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isLeft_1 (J2MEKeyFactory.jm_getInstance_0) l_input)))))

    
(unless (fboundp 'jm_isRight_1) (cl-defgeneric jm_isRight_1 (this p1)))
(cl-defmethod jm_isRight_1 ((this PlatformKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isRight_1 (J2MEKeyFactory.jm_getInstance_0) l_input)))))

    
(unless (fboundp 'jm_isUp_1) (cl-defgeneric jm_isUp_1 (this p1)))
(cl-defmethod jm_isUp_1 ((this PlatformKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isUp_1 (J2MEKeyFactory.jm_getInstance_0) l_input)))))

    
(unless (fboundp 'jm_isDown_1) (cl-defgeneric jm_isDown_1 (this p1)))
(cl-defmethod jm_isDown_1 ((this PlatformKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isDown_1 (J2MEKeyFactory.jm_getInstance_0) l_input)))))

    
(unless (fboundp 'jm_isEnter_1) (cl-defgeneric jm_isEnter_1 (this p1)))
(cl-defmethod jm_isEnter_1 ((this PlatformKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isEnter_1 (J2MEKeyFactory.jm_getInstance_0) l_input)))))


(JR.classPackage "PlatformKeyFactory" "org.allbinary.game.input")

