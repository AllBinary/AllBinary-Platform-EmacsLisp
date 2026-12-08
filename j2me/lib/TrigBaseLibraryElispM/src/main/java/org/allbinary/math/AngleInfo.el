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

(defclass AngleInfo (JObject)
  ((f_angleIncrementInfo :initform nil)
   (f_angle :initform 0)
   (f_frameUtil :initform nil)))

(defvar AngleInfo.jcell_ANGLE :jnone)
(defun AngleInfo.jstatic_ANGLE ()
  (when (eq AngleInfo.jcell_ANGLE :jnone) (setq AngleInfo.jcell_ANGLE nil) (setq AngleInfo.jcell_ANGLE "Angle: "))
  AngleInfo.jcell_ANGLE)
(defun AngleInfo.jset_ANGLE (value) (setq AngleInfo.jcell_ANGLE value))
(gv-define-simple-setter AngleInfo.jstatic_ANGLE AngleInfo.jset_ANGLE)

    
(defun AngleInfo.jm_getInstance_1 (l_angleIncrement)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AngleInfo.jnew_1 (jm_getAt_1 (AngleIncrementInfoFactory.jm_getInstance_0) l_angleIncrement))))))

    
(defun AngleInfo.jnew_1 (l_angleIncrementInfo)
  (let ((this (make-instance 'AngleInfo)))
    (AngleInfo.jinit_1 this l_angleIncrementInfo)
    this))

(defun AngleInfo.jinit_1 (this l_angleIncrementInfo)
    
    (setf (slot-value this 'f_angle) 0)
    (setf (slot-value this 'f_frameUtil) (FrameUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angleIncrementInfo) l_angleIncrementInfo)))
  this)

    
(unless (fboundp 'jm_adjustAngle_1) (cl-defgeneric jm_adjustAngle_1 (this p1)))
(cl-defmethod jm_adjustAngle_1 ((this AngleInfo) l_frame)
  (let (l_newAngle)
    (cl-block jreturn
        (setf l_newAngle (JR.i32 (- (JR.i32 (* (JR.i32 (jm_getAngleIncrement_0 (JR.lexicalField this 'f_angleIncrementInfo))) l_frame)) 90)))
        (jm_setAngle_1 this (JR.i16 (jm_adjustAngleToFrameAngle_1 (JR.lexicalField this 'f_frameUtil) l_newAngle))))))

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this AngleInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angle)))))

    
(unless (fboundp 'jm_setAngle_1) (cl-defgeneric jm_setAngle_1 (this p1)))
(cl-defmethod jm_setAngle_1 ((this AngleInfo) l_angle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angle) l_angle))))

    
(unless (fboundp 'jm_getAngleIncrementInfo_0) (cl-defgeneric jm_getAngleIncrementInfo_0 (this)))
(cl-defmethod jm_getAngleIncrementInfo_0 ((this AngleInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleIncrementInfo)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AngleInfo))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (AngleInfo.jstatic_ANGLE))
        (jm_appendshort_1 l_stringBuffer (JR.lexicalField this 'f_angle))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getAngleIncrementInfo_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "AngleInfo" "org.allbinary.math")

