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
;;;; package org.allbinary.input.motion.gesture

(defclass TouchMotionGestureFactory (JObject)
  ((f_LEFT :initform nil)
   (f_RIGHT :initform nil)
   (f_UP :initform nil)
   (f_DOWN :initform nil)
   (f_PRESSED :initform nil)
   (f_RELEASED :initform nil)
   (f_DIAGONAL_DOWN_RIGHT :initform nil)
   (f_DIAGONAL_DOWN_LEFT :initform nil)
   (f_DIAGONAL_UP_RIGHT :initform nil)
   (f_DIAGONAL_UP_LEFT :initform nil)
   (f_SCROLL_UP :initform nil)
   (f_SCROLL_DOWN :initform nil)
   (f_NO_MOTION :initform nil)
   (f_LAST_MOTION :initform nil)))

(defvar TouchMotionGestureFactory.jcell_instance :jnone)
(defun TouchMotionGestureFactory.jstatic_instance ()
  (when (eq TouchMotionGestureFactory.jcell_instance :jnone) (setq TouchMotionGestureFactory.jcell_instance nil) (setq TouchMotionGestureFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  TouchMotionGestureFactory.jcell_instance)
(defun TouchMotionGestureFactory.jset_instance (value) (setq TouchMotionGestureFactory.jcell_instance value))
(gv-define-simple-setter TouchMotionGestureFactory.jstatic_instance TouchMotionGestureFactory.jset_instance)

    
(defun TouchMotionGestureFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (TouchMotionGestureFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (TouchMotionGestureFactory.jstatic_instance) (TouchMotionGestureFactory.jnew_0))))
        (cl-return-from jreturn (TouchMotionGestureFactory.jstatic_instance)))))

    
(defun TouchMotionGestureFactory.jnew_0 ()
  (let ((this (make-instance 'TouchMotionGestureFactory)))
    (TouchMotionGestureFactory.jinit_0 this)
    this))

(defun TouchMotionGestureFactory.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_MAX)
    (cl-block jreturn
        (setf l_MAX (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
        (setf (JR.lexicalField this 'f_LEFT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 3)) "Left Touch"))
        (setf (JR.lexicalField this 'f_RIGHT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 4)) "Right Touch"))
        (setf (JR.lexicalField this 'f_UP) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 5)) "Up Touch"))
        (setf (JR.lexicalField this 'f_DOWN) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 6)) "Down Touch"))
        (setf (JR.lexicalField this 'f_PRESSED) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 7)) "Screen Press"))
        (setf (JR.lexicalField this 'f_RELEASED) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 8)) "Released"))
        (setf (JR.lexicalField this 'f_DIAGONAL_DOWN_RIGHT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 9)) "Diagonal Dn R"))
        (setf (JR.lexicalField this 'f_DIAGONAL_DOWN_LEFT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 10)) "Diagonal Dn L"))
        (setf (JR.lexicalField this 'f_DIAGONAL_UP_RIGHT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 11)) "Diagonal Up R"))
        (setf (JR.lexicalField this 'f_DIAGONAL_UP_LEFT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 12)) "Diagonal Up L"))
        (setf (JR.lexicalField this 'f_SCROLL_UP) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 13)) "Scroll Up"))
        (setf (JR.lexicalField this 'f_SCROLL_DOWN) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 14)) "Scroll Down"))
        (setf (JR.lexicalField this 'f_NO_MOTION) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 2)) "No Motion"))
        (setf (JR.lexicalField this 'f_LAST_MOTION) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 19)) "Last Motion"))))
  this)


(JR.classPackage "TouchMotionGestureFactory" "org.allbinary.input.motion.gesture")

