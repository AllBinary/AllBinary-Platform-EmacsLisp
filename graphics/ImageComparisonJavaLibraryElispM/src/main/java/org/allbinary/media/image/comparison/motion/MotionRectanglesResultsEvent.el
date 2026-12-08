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

(defclass MotionRectanglesResultsEvent (AllBinaryEventObject)
  ((f_frame :initform nil)
   (f_motionRectangles :initform nil)))

    
(defun MotionRectanglesResultsEvent.jnew_3 (l_anyType l_frame l_motionRectangles)
  (let ((this (make-instance 'MotionRectanglesResultsEvent)))
    (MotionRectanglesResultsEvent.jinit_3 this l_anyType l_frame l_motionRectangles)
    this))

(defun MotionRectanglesResultsEvent.jinit_3 (this l_anyType l_frame l_motionRectangles)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
    
     nil)
        (setf (JR.lexicalField this 'f_frame) l_frame)
        (jm_setMotionRectangles_1 this l_motionRectangles)))
  this)

    
(unless (fboundp 'jm_getMotionRectangles_0) (cl-defgeneric jm_getMotionRectangles_0 (this)))
(cl-defmethod jm_getMotionRectangles_0 ((this MotionRectanglesResultsEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionRectangles)))))

    
(unless (fboundp 'jm_setMotionRectangles_1) (cl-defgeneric jm_setMotionRectangles_1 (this p1)))
(cl-defmethod jm_setMotionRectangles_1 ((this MotionRectanglesResultsEvent) l_motionRectangles)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionRectangles) l_motionRectangles))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this MotionRectanglesResultsEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))
(JR.inheritStatics "MotionRectanglesResultsEvent" "AllBinaryEventObject")


(JR.classPackage "MotionRectanglesResultsEvent" "org.allbinary.media.image.comparison.motion")

