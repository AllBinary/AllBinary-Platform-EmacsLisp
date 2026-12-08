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
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonsPaintable (Paintable)
  ((f_foregroundBasicColor :initform nil)
   (f_foregroundColor :initform 0)
   (f_basicSetColorUtil :initform nil)
   (f_touchButtonFactory :initform nil)))

    
(defun TouchButtonsPaintable.jnew_1 (l_basicColor)
  (let ((this (make-instance 'TouchButtonsPaintable)))
    (TouchButtonsPaintable.jinit_1 this l_basicColor)
    this))

(defun TouchButtonsPaintable.jinit_1 (this l_basicColor)
  (JR.superInit "Paintable" 0 this)
    
    
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    (setf (slot-value this 'f_touchButtonFactory) (TouchButtonFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_foregroundBasicColor) l_basicColor)
        (setf (JR.lexicalField this 'f_foregroundColor) (jm_intValue_0 l_basicColor))))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this TouchButtonsPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_list l_touchButton l_index)
    (cl-block jreturn
        (setf l_list (jm_getList_0 (JR.lexicalField this 'f_touchButtonFactory)))
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (JR.lexicalField this 'f_foregroundBasicColor) (JR.lexicalField this 'f_foregroundColor))
        (setf l_touchButton nil)
        (progn
            (setf l_index (jm_size_0 l_list))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_touchButton (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_paint_1 l_touchButton l_graphics)))))
        (progn
            (setf l_index (jm_size_0 l_list))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_touchButton (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_paintHint_1 l_touchButton l_graphics)))))))))
(JR.inheritStatics "TouchButtonsPaintable" "Paintable")


(JR.classPackage "TouchButtonsPaintable" "org.allbinary.input.motion.button")

