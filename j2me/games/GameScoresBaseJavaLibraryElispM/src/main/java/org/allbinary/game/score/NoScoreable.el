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
;;;; package org.allbinary.game.score

(defclass NoScoreable (Scoreable)
  ())

(defvar NoScoreable.jcell_SINGLETON :jnone)
(defun NoScoreable.jstatic_SINGLETON ()
  (when (eq NoScoreable.jcell_SINGLETON :jnone) (setq NoScoreable.jcell_SINGLETON nil) (setq NoScoreable.jcell_SINGLETON (NoScoreable.jnew_0)))
  NoScoreable.jcell_SINGLETON)
(defun NoScoreable.jset_SINGLETON (value) (setq NoScoreable.jcell_SINGLETON value))
(gv-define-simple-setter NoScoreable.jstatic_SINGLETON NoScoreable.jset_SINGLETON)

    
(defun NoScoreable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoScoreable.jstatic_SINGLETON)))))

    
(defun NoScoreable.jnew_0 ()
  (let ((this (make-instance 'NoScoreable)))
    (NoScoreable.jinit_0 this)
    this))

(defun NoScoreable.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Scoreable" 1 this 0) nil)))
  this)

    
(unless (fboundp 'jm_addPoints_1) (cl-defgeneric jm_addPoints_1 (this p1)))
(cl-defmethod jm_addPoints_1 ((this NoScoreable) l_points)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removePoints_1) (cl-defgeneric jm_removePoints_1 (this p1)))
(cl-defmethod jm_removePoints_1 ((this NoScoreable) l_points)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NoScoreable" "Scoreable")


(JR.classPackage "NoScoreable" "org.allbinary.game.score")

