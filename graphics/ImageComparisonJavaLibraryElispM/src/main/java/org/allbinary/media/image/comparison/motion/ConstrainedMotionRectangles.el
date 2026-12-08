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
;;;; package org.allbinary.media.image.comparison.motion

(defclass ConstrainedMotionRectangles (MotionRectangles)
  ((f_logUtil :initform nil)
   (f_motionRectangleConstraintsInterface :initform nil)))

(defvar ConstrainedMotionRectangles.jcell_NAME :jnone)
(defun ConstrainedMotionRectangles.jstatic_NAME ()
  (when (eq ConstrainedMotionRectangles.jcell_NAME :jnone) (setq ConstrainedMotionRectangles.jcell_NAME nil) (setq ConstrainedMotionRectangles.jcell_NAME "constrainedMotionRectangles_"))
  ConstrainedMotionRectangles.jcell_NAME)
(defun ConstrainedMotionRectangles.jset_NAME (value) (setq ConstrainedMotionRectangles.jcell_NAME value))
(gv-define-simple-setter ConstrainedMotionRectangles.jstatic_NAME ConstrainedMotionRectangles.jset_NAME)

    
(defun ConstrainedMotionRectangles.jnew_2 (l_motionRectangleConstraintsInterface l_motionRectangles)
  (let ((this (make-instance 'ConstrainedMotionRectangles)))
    (ConstrainedMotionRectangles.jinit_2 this l_motionRectangleConstraintsInterface l_motionRectangles)
    this))

(defun ConstrainedMotionRectangles.jinit_2 (this l_motionRectangleConstraintsInterface l_motionRectangles)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MotionRectangles" 2 this (ConstrainedMotionRectangles.jstatic_NAME) (jm_getImageComparisonResult_0 l_motionRectangles))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (jm_setMotionRectangleConstraintsInterface_1 this l_motionRectangleConstraintsInterface)))
  this)

    
(unless (fboundp 'jm_applyMotionRectangleConstraints_1) (cl-defgeneric jm_applyMotionRectangleConstraints_1 (this p1)))
(cl-defmethod jm_applyMotionRectangleConstraints_1 ((this ConstrainedMotionRectangles) l_motionRectangles)
  (let (l_bufferedImageArray l_bufferedImage l_vector l_vector2 l_size l_motionRectangle l_rectangle l_isTooSmall l_isAreaTooSmall l_isTooBig l_isValid l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Start - Size Before: " (JR.str (jm_size_0 (jm_getVector_0 l_motionRectangles)))) this "applyMotionRectangleConstraints")
        (setf l_bufferedImageArray (jm_getBufferedImages_0 (jm_getImageComparisonResult_0 l_motionRectangles)))
        (setf l_bufferedImage (aref l_bufferedImageArray 1))
        (setf l_vector (BasicArrayListD.jnew_0))
        (setf l_vector2 (jm_getVector_0 l_motionRectangles))
        (setf l_size (jm_size_0 l_vector2))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_motionRectangle (jm_get_1 l_vector2 l_index))
            (setf l_rectangle (jm_getRectangle_0 l_motionRectangle))
            (setf l_isTooSmall (jm_isTooSmall_1 (jm_getMotionRectangleConstraintsInterface_0 this) l_rectangle))
            (if l_isTooSmall
                (progn
                (cl-return-from jcontinue)))
            (setf l_isAreaTooSmall (jm_isAreaTooSmall_1 (jm_getMotionRectangleConstraintsInterface_0 this) l_rectangle))
            (if l_isAreaTooSmall
                (progn
                (cl-return-from jcontinue)))
            (setf l_isTooBig (jm_isTooBig_1 (jm_getMotionRectangleConstraintsInterface_0 this) l_rectangle))
            (if l_isTooBig
                (progn
                (cl-return-from jcontinue)))
            (setf l_isValid (jm_isValid_3 (jm_getMotionRectangleConstraintsInterface_0 this) (jm_getFrameTwo_0 (jm_getImageComparisonResult_0 this)) l_bufferedImage (jm_getRectangle_0 l_motionRectangle)))
            (if (not l_isValid)
                (progn
                (cl-return-from jcontinue)))
            (if (and (and (and (not l_isTooSmall) (not l_isAreaTooSmall)) (not l_isTooBig)) l_isValid)
                (progn
                (jm_add_1 l_vector l_motionRectangle))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setVector_1 this l_vector))))

    
(unless (fboundp 'jm_getMotionRectangleConstraintsInterface_0) (cl-defgeneric jm_getMotionRectangleConstraintsInterface_0 (this)))
(cl-defmethod jm_getMotionRectangleConstraintsInterface_0 ((this ConstrainedMotionRectangles))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionRectangleConstraintsInterface)))))

    
(unless (fboundp 'jm_setMotionRectangleConstraintsInterface_1) (cl-defgeneric jm_setMotionRectangleConstraintsInterface_1 (this p1)))
(cl-defmethod jm_setMotionRectangleConstraintsInterface_1 ((this ConstrainedMotionRectangles) l_motionRectangleConstraintsInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionRectangleConstraintsInterface) l_motionRectangleConstraintsInterface))))
(JR.inheritStatics "ConstrainedMotionRectangles" "MotionRectangles")


(JR.classPackage "ConstrainedMotionRectangles" "org.allbinary.media.image.comparison.motion")

