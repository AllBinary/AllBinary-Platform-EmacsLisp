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

(defclass MotionRectanglesResultsFrameCacheable (JObject)
  ((f_motionRectangles :initform nil)
   (f_frame :initform nil)))

(JR.registerInterfaces (quote MotionRectanglesResultsFrameCacheable) (quote (CacheableInterface )))

    
(defun MotionRectanglesResultsFrameCacheable.jnew_2 (l_motionRectangles l_frame)
  (let ((this (make-instance 'MotionRectanglesResultsFrameCacheable)))
    (MotionRectanglesResultsFrameCacheable.jinit_2 this l_motionRectangles l_frame)
    this))

(defun MotionRectanglesResultsFrameCacheable.jinit_2 (this l_motionRectangles l_frame)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frame) l_frame)
        (jm_setMotionRectangles_1 this l_motionRectangles)))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this MotionRectanglesResultsFrameCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))

    
(unless (fboundp 'jm_getMotionRectangles_0) (cl-defgeneric jm_getMotionRectangles_0 (this)))
(cl-defmethod jm_getMotionRectangles_0 ((this MotionRectanglesResultsFrameCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionRectangles)))))

    
(unless (fboundp 'jm_setMotionRectangles_1) (cl-defgeneric jm_setMotionRectangles_1 (this p1)))
(cl-defmethod jm_setMotionRectangles_1 ((this MotionRectanglesResultsFrameCacheable) l_motionRectangles)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionRectangles) l_motionRectangles))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this MotionRectanglesResultsFrameCacheable))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.className this))
        (jm_append_1 l_stringBuffer " Frame: ")
        (jm_append_1 l_stringBuffer (JR.toString (jm_getKey_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "MotionRectanglesResultsFrameCacheable" "CacheableInterface")


(JR.classPackage "MotionRectanglesResultsFrameCacheable" "org.allbinary.media.image.comparison.motion")

