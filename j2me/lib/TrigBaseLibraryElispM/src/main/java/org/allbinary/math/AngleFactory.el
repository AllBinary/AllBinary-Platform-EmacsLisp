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

(defclass AngleFactory (JObject)
  ((f_logUtil :initform nil)
   (f_TOTAL_ANGLE :initform 0)
   (f_QUARTER_TOTAL_ANGLE :initform 0)
   (f_angleArray :initform nil)
   (f_NEGATIVE_ONE :initform 0)
   (f_NOT_ANGLE :initform nil)
   (f_DOWN :initform nil)
   (f_UP :initform nil)
   (f_LEFT :initform nil)
   (f_RIGHT :initform nil)
   (f_frameUtil :initform nil)))

(defvar AngleFactory.jcell_instance :jnone)
(defun AngleFactory.jstatic_instance ()
  (when (eq AngleFactory.jcell_instance :jnone) (setq AngleFactory.jcell_instance nil) (setq AngleFactory.jcell_instance (AngleFactory.jnew_0)))
  AngleFactory.jcell_instance)
(defun AngleFactory.jset_instance (value) (setq AngleFactory.jcell_instance value))
(gv-define-simple-setter AngleFactory.jstatic_instance AngleFactory.jset_instance)

    
(defun AngleFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AngleFactory.jstatic_instance)))))

    
(defun AngleFactory.jnew_0 ()
  (let ((this (make-instance 'AngleFactory)))
    (AngleFactory.jinit_0 this)
    this))

(defun AngleFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_TOTAL_ANGLE) 360)
    (setf (slot-value this 'f_QUARTER_TOTAL_ANGLE) 90)
    (setf (slot-value this 'f_angleArray) (JR.newArray nil (JR.i32 (JR.lexicalField this 'f_TOTAL_ANGLE))))
    (setf (slot-value this 'f_NEGATIVE_ONE) (JR.i16 (JR.i32 (- 1))))
    (setf (slot-value this 'f_NOT_ANGLE) (NamedAngle.jnew_2 (JR.lexicalField this 'f_NEGATIVE_ONE) (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY)))
    
    
    
    
    (setf (slot-value this 'f_frameUtil) (FrameUtil.jm_getInstance_0))
  (let (l_commonPhoneStrings l_total l_index)
    (cl-block jreturn
        (setf l_commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (setf l_total (JR.i16 (length (JR.lexicalField this 'f_angleArray))))
        (setf (JR.lexicalField this 'f_UP) (NamedAngle.jnew_2 (JR.i16 0) (slot-value l_commonPhoneStrings 'f_UP)))
        (setf (aref (JR.lexicalField this 'f_angleArray) 0) (JR.lexicalField this 'f_UP))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index 90)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_angleArray) l_index) (Angle.jnew_1 (JR.i16 l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_RIGHT) (NamedAngle.jnew_2 (JR.i16 90) (slot-value l_commonPhoneStrings 'f_RIGHT)))
        (setf (aref (JR.lexicalField this 'f_angleArray) 90) (JR.lexicalField this 'f_RIGHT))
        (progn
            (setf l_index 91)
            (cl-block jbreak (while (< l_index 180)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_angleArray) l_index) (Angle.jnew_1 (JR.i16 l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_DOWN) (NamedAngle.jnew_2 (JR.i16 180) (slot-value l_commonPhoneStrings 'f_DOWN)))
        (setf (aref (JR.lexicalField this 'f_angleArray) 180) (JR.lexicalField this 'f_DOWN))
        (progn
            (setf l_index 181)
            (cl-block jbreak (while (< l_index 270)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_angleArray) l_index) (Angle.jnew_1 (JR.i16 l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_LEFT) (NamedAngle.jnew_2 (JR.i16 270) (slot-value l_commonPhoneStrings 'f_LEFT)))
        (setf (aref (JR.lexicalField this 'f_angleArray) 270) (JR.lexicalField this 'f_LEFT))
        (progn
            (setf l_index 271)
            (cl-block jbreak (while (< l_index (JR.i32 l_total))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_angleArray) l_index) (Angle.jnew_1 (JR.i16 l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_getAt_1) (cl-defgeneric jm_getAt_1 (this p1)))
(cl-defmethod jm_getAt_1 ((this AngleFactory) l_index)
  (let (l_adjustedIndex)
    (cl-block jreturn
        (setf l_adjustedIndex (jm_adjustAngleToFrameAngle_1 (JR.lexicalField this 'f_frameUtil) l_index))
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_angleArray) l_adjustedIndex)))))

    
(unless (fboundp 'jm_getClosestDirection_1) (cl-defgeneric jm_getClosestDirection_1 (this p1)))
(cl-defmethod jm_getClosestDirection_1 ((this AngleFactory) l_angle)
  (let ()
    (cl-block jreturn
        (if (or (and (>= l_angle 315) (< l_angle 360)) (and (>= l_angle 0) (< l_angle 45)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_UP)))
            (if (and (>= l_angle 45) (< l_angle 135))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_RIGHT)))
            (if (and (>= l_angle 135) (< l_angle 225))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_DOWN)))
            (if (and (>= l_angle 225) (< l_angle 315))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_LEFT)))))))
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGeneralDirection_0) (cl-defgeneric jm_getGeneralDirection_0 (this)))
(cl-defmethod jm_getGeneralDirection_0 ((this AngleFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NOT_ANGLE)))))

    
(defun AngleFactory.jm_main_1 (l_args)
  (let (l_stringMaker l_angleFactory l_index)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_angleFactory (AngleFactory.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index 360)
                (cl-block jcontinue
            (jm_append_1 (jm_appendshort_1 (jm_append_1 (jm_appendint_1 l_stringMaker l_index) (slot-value (CommonSeps.jm_getInstance_0) 'f_FORWARD_SLASH)) (jm_getValue_0 (jm_getClosestDirection_1 l_angleFactory l_index))) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_putF_3 (LogUtil.jm_getInstance_0) (jm_toString_0 l_stringMaker) "main" "main"))))


(JR.classPackage "AngleFactory" "org.allbinary.math")

