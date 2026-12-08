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
;;;; package org.allbinary.input.automation.module

(defclass MotionRectangleConstraints (JObject)
  ((f_minDimension :initform nil)
   (f_maxDimension :initform nil)
   (f_maxMotionRectangles :initform 0)
   (f_minArea :initform 0)))

(JR.registerInterfaces (quote MotionRectangleConstraints) (quote (MotionRectangleConstraintsInterface )))

    
(defun MotionRectangleConstraints.jnew_0 ()
  (let ((this (make-instance 'MotionRectangleConstraints)))
    (MotionRectangleConstraints.jinit_0 this)
    this))

(defun MotionRectangleConstraints.jinit_0 (this)
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getMinDimension_0) (cl-defgeneric jm_getMinDimension_0 (this)))
(cl-defmethod jm_getMinDimension_0 ((this MotionRectangleConstraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minDimension)))))

    
(unless (fboundp 'jm_getMaxDimension_0) (cl-defgeneric jm_getMaxDimension_0 (this)))
(cl-defmethod jm_getMaxDimension_0 ((this MotionRectangleConstraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxDimension)))))

    
(unless (fboundp 'jm_isTooSmall_1) (cl-defgeneric jm_isTooSmall_1 (this p1)))
(cl-defmethod jm_isTooSmall_1 ((this MotionRectangleConstraints) l_rectangle)
  (let ()
    (cl-block jreturn
        (if (or (< (slot-value l_rectangle 'f_width) (slot-value (jm_getMinDimension_0 this) 'f_width)) (< (slot-value l_rectangle 'f_height) (slot-value (jm_getMinDimension_0 this) 'f_height)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isAreaTooSmall_1) (cl-defgeneric jm_isAreaTooSmall_1 (this p1)))
(cl-defmethod jm_isAreaTooSmall_1 ((this MotionRectangleConstraints) l_rectangle)
  (let ()
    (cl-block jreturn
        (if (< (JR.i32 (* (slot-value l_rectangle 'f_width) (slot-value l_rectangle 'f_height))) (jm_getMinArea_0 this))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isTooBig_1) (cl-defgeneric jm_isTooBig_1 (this p1)))
(cl-defmethod jm_isTooBig_1 ((this MotionRectangleConstraints) l_rectangle)
  (let ()
    (cl-block jreturn
        (if (or (> (slot-value l_rectangle 'f_width) (slot-value (jm_getMaxDimension_0 this) 'f_width)) (> (slot-value l_rectangle 'f_height) (slot-value (jm_getMaxDimension_0 this) 'f_height)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isValid_3) (cl-defgeneric jm_isValid_3 (this p1 p2 p3)))
(cl-defmethod jm_isValid_3 ((this MotionRectangleConstraints) l_frame l_bufferedImage l_rectangle)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setMinDimension_1) (cl-defgeneric jm_setMinDimension_1 (this p1)))
(cl-defmethod jm_setMinDimension_1 ((this MotionRectangleConstraints) l_minDimension)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minDimension) l_minDimension))))

    
(unless (fboundp 'jm_setMaxDimension_1) (cl-defgeneric jm_setMaxDimension_1 (this p1)))
(cl-defmethod jm_setMaxDimension_1 ((this MotionRectangleConstraints) l_maxDimension)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxDimension) l_maxDimension))))

    
(unless (fboundp 'jm_getMaxMotionRectangles_0) (cl-defgeneric jm_getMaxMotionRectangles_0 (this)))
(cl-defmethod jm_getMaxMotionRectangles_0 ((this MotionRectangleConstraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxMotionRectangles)))))

    
(unless (fboundp 'jm_setMaxMotionRectangles_1) (cl-defgeneric jm_setMaxMotionRectangles_1 (this p1)))
(cl-defmethod jm_setMaxMotionRectangles_1 ((this MotionRectangleConstraints) l_maxMotionRectangles)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxMotionRectangles) l_maxMotionRectangles))))

    
(unless (fboundp 'jm_getMinArea_0) (cl-defgeneric jm_getMinArea_0 (this)))
(cl-defmethod jm_getMinArea_0 ((this MotionRectangleConstraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minArea)))))

    
(unless (fboundp 'jm_setMinArea_1) (cl-defgeneric jm_setMinArea_1 (this p1)))
(cl-defmethod jm_setMinArea_1 ((this MotionRectangleConstraints) l_minArea)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minArea) l_minArea))))
(JR.inheritStatics "MotionRectangleConstraints" "MotionRectangleConstraintsInterface")


(JR.classPackage "MotionRectangleConstraints" "org.allbinary.input.automation.module")

