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

(defclass ConsolidateMotionRectangles (MotionRectangles)
  ((f_logUtil :initform nil)))

(defvar ConsolidateMotionRectangles.jcell_NAME :jnone)
(defun ConsolidateMotionRectangles.jstatic_NAME ()
  (when (eq ConsolidateMotionRectangles.jcell_NAME :jnone) (setq ConsolidateMotionRectangles.jcell_NAME nil) (setq ConsolidateMotionRectangles.jcell_NAME "consolidatedMotionRectangles_"))
  ConsolidateMotionRectangles.jcell_NAME)
(defun ConsolidateMotionRectangles.jset_NAME (value) (setq ConsolidateMotionRectangles.jcell_NAME value))
(gv-define-simple-setter ConsolidateMotionRectangles.jstatic_NAME ConsolidateMotionRectangles.jset_NAME)

    
(defun ConsolidateMotionRectangles.jnew_1 (l_motionRectangles)
  (let ((this (make-instance 'ConsolidateMotionRectangles)))
    (ConsolidateMotionRectangles.jinit_1 this l_motionRectangles)
    this))

(defun ConsolidateMotionRectangles.jinit_1 (this l_motionRectangles)
  (let (l_vector l_size l_motionRectangle l_index)
    (cl-block jreturn
        (progn (JR.superInit "MotionRectangles" 2 this (ConsolidateMotionRectangles.jstatic_NAME) (jm_getImageComparisonResult_0 l_motionRectangles))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (setf l_vector (jm_getVector_0 l_motionRectangles))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_motionRectangle (jm_get_1 l_vector l_index))
            (jm_add_1 l_vector (jm_clone_0 l_motionRectangle)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_consolidateMotionRectangles_0 this)))
  this)

    
(unless (fboundp 'jm_consolidateMotionRectangles_0) (cl-defgeneric jm_consolidateMotionRectangles_0 (this)))
(cl-defmethod jm_consolidateMotionRectangles_0 ((this ConsolidateMotionRectangles))
  (let (l_vector l_removeVector l_size l_motionRectangle l_motionRectangle2 l_rectangle l_rectangle2 l_x2 l_y2 l_rightX l_bottomY l_i l_index)
    (cl-block jreturn
        (setf l_vector (jm_getVector_0 this))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Start - Size Before: " (JR.str (jm_size_0 l_vector))) this "consolidateMotionRectangleConstraints")
        (setf l_removeVector (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_motionRectangle (jm_get_1 l_vector l_index))
            (progn
                (setf l_i (JR.i32 (+ l_index 1)))
                (cl-block jbreak (while (< l_i (jm_size_0 l_vector))
                    (cl-block jcontinue
                (setf l_motionRectangle2 (jm_get_1 l_vector l_i))
                (setf l_rectangle (jm_getRectangle_0 l_motionRectangle))
                (setf l_rectangle2 (jm_getRectangle_0 l_motionRectangle2))
                (setf l_x2 (JR.i32 (+ (slot-value l_rectangle 'f_x) (slot-value l_rectangle 'f_width))))
                (setf l_y2 (JR.i32 (+ (slot-value l_rectangle 'f_y) (slot-value l_rectangle 'f_height))))
                (setf l_rightX (JR.i32 (+ (slot-value l_rectangle2 'f_x) (slot-value l_rectangle2 'f_width))))
                (setf l_bottomY (JR.i32 (+ (slot-value l_rectangle2 'f_y) (slot-value l_rectangle2 'f_height))))
                (if (and (and (and (<= (slot-value l_rectangle 'f_x) (slot-value l_rectangle2 'f_x)) (<= (slot-value l_rectangle 'f_y) (slot-value l_rectangle2 'f_y))) (>= l_x2 l_rightX)) (>= l_y2 l_bottomY))
                    (progn
                    (jm_add_1 l_removeVector l_motionRectangle2))))
                    (setf l_i (JR.i32 (+ l_i 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_remove_1 this l_removeVector))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this ConsolidateMotionRectangles) l_removeVector)
  (let (l_vector l_size l_index)
    (cl-block jreturn
        (setf l_vector (jm_getVector_0 this))
        (setf l_size (jm_size_0 l_removeVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_remove_1 l_vector (jm_get_1 l_removeVector l_index)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "ConsolidateMotionRectangles" "MotionRectangles")


(JR.classPackage "ConsolidateMotionRectangles" "org.allbinary.media.image.comparison.motion")

