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

(defclass Scoreable (JObject)
  ((f_points :initform 0)))

(JR.registerInterfaces (quote Scoreable) (quote (ScoreableInterface )))

(defvar Scoreable.jcell_ID :jnone)
(defun Scoreable.jstatic_ID ()
  (when (eq Scoreable.jcell_ID :jnone) (setq Scoreable.jcell_ID nil) (setq Scoreable.jcell_ID (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 3)))
  Scoreable.jcell_ID)
(defun Scoreable.jset_ID (value) (setq Scoreable.jcell_ID value))
(gv-define-simple-setter Scoreable.jstatic_ID Scoreable.jset_ID)

    
(defun Scoreable.jnew_1 (l_points)
  (let ((this (make-instance 'Scoreable)))
    (Scoreable.jinit_1 this l_points)
    this))

(defun Scoreable.jinit_1 (this l_points)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) l_points)))
  this)

    
(unless (fboundp 'jm_addPoints_1) (cl-defgeneric jm_addPoints_1 (this p1)))
(cl-defmethod jm_addPoints_1 ((this Scoreable) l_points)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) (JR.i32 (+ (JR.lexicalField this 'f_points) l_points))))))

    
(unless (fboundp 'jm_removePoints_1) (cl-defgeneric jm_removePoints_1 (this p1)))
(cl-defmethod jm_removePoints_1 ((this Scoreable) l_points)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) (JR.i32 (- (JR.lexicalField this 'f_points) l_points))))))

    
(unless (fboundp 'jm_setPoints_1) (cl-defgeneric jm_setPoints_1 (this p1)))
(cl-defmethod jm_setPoints_1 ((this Scoreable) l_points)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) l_points))))

    
(unless (fboundp 'jm_getPoints_0) (cl-defgeneric jm_getPoints_0 (this)))
(cl-defmethod jm_getPoints_0 ((this Scoreable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_points)))))
(JR.inheritStatics "Scoreable" "ScoreableInterface")


(JR.classPackage "Scoreable" "org.allbinary.game.score")

