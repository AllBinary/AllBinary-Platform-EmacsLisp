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
;;;; package org.allbinary.math

(defclass AngleIncrementInfoFactory (JObject)
  ((f_angleIncrementInfo :initform nil)))

(defvar AngleIncrementInfoFactory.jcell_instance :jnone)
(defun AngleIncrementInfoFactory.jstatic_instance ()
  (when (eq AngleIncrementInfoFactory.jcell_instance :jnone) (setq AngleIncrementInfoFactory.jcell_instance nil) (setq AngleIncrementInfoFactory.jcell_instance (AngleIncrementInfoFactory.jnew_0)))
  AngleIncrementInfoFactory.jcell_instance)
(defun AngleIncrementInfoFactory.jset_instance (value) (setq AngleIncrementInfoFactory.jcell_instance value))
(gv-define-simple-setter AngleIncrementInfoFactory.jstatic_instance AngleIncrementInfoFactory.jset_instance)

(defun AngleIncrementInfoFactory.jnew_0 ()
  (let ((this (make-instance 'AngleIncrementInfoFactory)))
    (AngleIncrementInfoFactory.jinit_0 this)
    this))

(defun AngleIncrementInfoFactory.jinit_0 (this)
    (setf (slot-value this 'f_angleIncrementInfo) (JR.newArray nil (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE))))
  this)

    
(defun AngleIncrementInfoFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AngleIncrementInfoFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getAt_1) (cl-defgeneric jm_getAt_1 (this p1)))
(cl-defmethod jm_getAt_1 ((this AngleIncrementInfoFactory) l_angleIncrement)
  (let (l_halfAngleIncrement l_angleIncrementInfo l_angleIncrementInfoCanBeNull)
    (cl-block jreturn
        (setf l_halfAngleIncrement (ash (JR.i32 l_angleIncrement) (- (logand 1 31))))
        (setf l_angleIncrementInfo nil)
        (setf l_angleIncrementInfoCanBeNull (aref (JR.lexicalField this 'f_angleIncrementInfo) l_halfAngleIncrement))
        (if (null l_angleIncrementInfoCanBeNull)
            (progn
            (setf l_angleIncrementInfo (AngleIncrementInfo.jnew_1 l_angleIncrement))
            (setf (aref (JR.lexicalField this 'f_angleIncrementInfo) l_halfAngleIncrement) l_angleIncrementInfo)
            (cl-return-from jreturn l_angleIncrementInfo))
            (progn
            (setf l_angleIncrementInfo l_angleIncrementInfoCanBeNull)))
        (cl-return-from jreturn l_angleIncrementInfo))))


(JR.classPackage "AngleIncrementInfoFactory" "org.allbinary.math")

