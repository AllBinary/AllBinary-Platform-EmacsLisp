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

(defclass CommonButtons (JObject)
  ((f_STANDARD_BUTTON_SIZE :initform 0)
   (f_NORMAL_BUTTON :initform nil)
   (f_LARGE_BUTTON :initform nil)))

(defvar CommonButtons.jcell_instance :jnone)
(defun CommonButtons.jstatic_instance ()
  (when (eq CommonButtons.jcell_instance :jnone) (setq CommonButtons.jcell_instance nil) (setq CommonButtons.jcell_instance (CommonButtons.jnew_0)))
  CommonButtons.jcell_instance)
(defun CommonButtons.jset_instance (value) (setq CommonButtons.jcell_instance value))
(gv-define-simple-setter CommonButtons.jstatic_instance CommonButtons.jset_instance)

    
(defun CommonButtons.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CommonButtons.jstatic_instance)))))

    
(defun CommonButtons.jnew_0 ()
  (let ((this (make-instance 'CommonButtons)))
    (CommonButtons.jinit_0 this)
    this))

(defun CommonButtons.jinit_0 (this)
    
    
    
  (let (l_displayInfo l_commonButtonSize l_totalColumns l_totalRows l_max)
    (cl-block jreturn
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_commonButtonSize 128)
        (cl-block jbreak (while (> l_commonButtonSize 64)
                (cl-block jcontinue
            (setf l_totalColumns (JR.idiv (jm_getLastWidth_0 l_displayInfo) l_commonButtonSize))
            (setf l_totalRows (JR.idiv (jm_getLastHeight_0 l_displayInfo) l_commonButtonSize))
            (setf l_max l_totalColumns)
            (if (> l_totalRows l_max)
                (progn
                (setf l_max l_totalRows)))
            (if (> l_max 9)
                (progn
                (cl-return-from jbreak)))
            (setf l_commonButtonSize (ash l_commonButtonSize (- (logand 1 31)))))))
        (setf (JR.lexicalField this 'f_STANDARD_BUTTON_SIZE) l_commonButtonSize)
        (setf (JR.lexicalField this 'f_NORMAL_BUTTON) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) (JR.lexicalField this 'f_STANDARD_BUTTON_SIZE) (JR.lexicalField this 'f_STANDARD_BUTTON_SIZE)))
        (setf (JR.lexicalField this 'f_LARGE_BUTTON) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) (JR.i32 (ash (JR.lexicalField this 'f_STANDARD_BUTTON_SIZE) (logand 1 31))) (JR.i32 (ash (JR.lexicalField this 'f_STANDARD_BUTTON_SIZE) (logand 1 31)))))))
  this)


(JR.classPackage "CommonButtons" "org.allbinary.input.motion.button")

