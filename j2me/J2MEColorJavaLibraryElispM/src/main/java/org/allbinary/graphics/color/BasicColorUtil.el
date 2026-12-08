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
;;;; package org.allbinary.graphics.color

(defclass BasicColorUtil (JObject)
  ((f_ZERO_ARRAY :initform nil)
   (f_ALPHA :initform 0)
   (f_isAlpha :initform nil)
   (f_ffOpaque :initform nil)))

(defvar BasicColorUtil.jcell_instance :jnone)
(defun BasicColorUtil.jstatic_instance ()
  (when (eq BasicColorUtil.jcell_instance :jnone) (setq BasicColorUtil.jcell_instance nil) (setq BasicColorUtil.jcell_instance (BasicColorUtil.jnew_0)))
  BasicColorUtil.jcell_instance)
(defun BasicColorUtil.jset_instance (value) (setq BasicColorUtil.jcell_instance value))
(gv-define-simple-setter BasicColorUtil.jstatic_instance BasicColorUtil.jset_instance)

(defun BasicColorUtil.jnew_0 ()
  (let ((this (make-instance 'BasicColorUtil)))
    (BasicColorUtil.jinit_0 this)
    this))

(defun BasicColorUtil.jinit_0 (this)
    (setf (slot-value this 'f_ZERO_ARRAY) (JR.newArray nil 0))
    (setf (slot-value this 'f_ALPHA) (JR.i32 #xFF000000))
    (setf (slot-value this 'f_isAlpha) t)
    (setf (slot-value this 'f_ffOpaque) t)
  this)

    
(defun BasicColorUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicColorUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getRGB_3) (cl-defgeneric jm_getRGB_3 (this p1 p2 p3)))
(cl-defmethod jm_getRGB_3 ((this BasicColorUtil) l_red l_green l_blue)
  (let (l_value)
    (cl-block jreturn
        (setf l_value 0)
        (if (JR.lexicalField this 'f_isAlpha)
            (progn
            (if (JR.lexicalField this 'f_ffOpaque)
                (progn
                (setf l_value (JR.lexicalField this 'f_ALPHA))))))
        (setf l_value (logior (JR.i32 (ash l_red (logand 16 31))) l_value))
        (setf l_value (logior (JR.i32 (ash l_green (logand 8 31))) l_value))
        (setf l_value (logior l_blue l_value))
        (cl-return-from jreturn l_value))))

    
(unless (fboundp 'jm_getARGB_4) (cl-defgeneric jm_getARGB_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getARGB_4 ((this BasicColorUtil) l_alphaValue l_r l_g l_b)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (logand (JR.i32 (ash l_alphaValue (logand 24 31))) (JR.lexicalField this 'f_ALPHA)) (logand (JR.i32 (ash l_r (logand 16 31))) (JR.i32 #x00FF0000)))) (logand (JR.i32 (ash l_g (logand 8 31))) (JR.i32 #x0000FF00)))) (logand l_b (JR.i32 #x000000FF))))))))

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this BasicColorUtil) l_alphaValue l_color)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (logand (JR.i32 (ash l_alphaValue (logand 24 31))) (JR.lexicalField this 'f_ALPHA)) l_color))))))

    
(unless (fboundp 'jm_invert_1) (cl-defgeneric jm_invert_1 (this p1)))
(cl-defmethod jm_invert_1 ((this BasicColorUtil) l_color)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (logior (JR.i32 (- #xFFFFFF l_color)) (JR.lexicalField this 'f_ALPHA))))))


(JR.classPackage "BasicColorUtil" "org.allbinary.graphics.color")

