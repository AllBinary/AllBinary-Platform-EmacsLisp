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
;;;; package org.allbinary.game.input

(defclass GameInputProcessorUtil (JObject)
  ())

(defun GameInputProcessorUtil.jnew_0 ()
  (let ((this (make-instance 'GameInputProcessorUtil)))
    (GameInputProcessorUtil.jinit_0 this)
    this))

(defun GameInputProcessorUtil.jinit_0 (this)
  this)

    
(defun GameInputProcessorUtil.jm_init_1 (l_inputProcessorArray)
  (let (l_noInputProcessor l_total l_inputProcessorCanBeNull l_index)
    (cl-block jreturn
        (setf l_noInputProcessor (GameInputProcessor.jm_getInstance_0))
        (setf l_total (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_total)
                (cl-block jcontinue
            (setf l_inputProcessorCanBeNull (aref l_inputProcessorArray l_index))
            (if (null l_inputProcessorCanBeNull)
                (progn
                (setf (aref l_inputProcessorArray l_index) l_noInputProcessor))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "GameInputProcessorUtil" "org.allbinary.game.input")

