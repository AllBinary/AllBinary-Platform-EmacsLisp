;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass LinePathAnimation (JObject)
  ())

(defvar LinePathAnimation.jcell_instance :jnone)
(defun LinePathAnimation.jstatic_instance ()
  (when (eq LinePathAnimation.jcell_instance :jnone) (setq LinePathAnimation.jcell_instance nil) (setq LinePathAnimation.jcell_instance (LinePathAnimation.jnew_0)))
  LinePathAnimation.jcell_instance)
(defun LinePathAnimation.jset_instance (value) (setq LinePathAnimation.jcell_instance value))
(gv-define-simple-setter LinePathAnimation.jstatic_instance LinePathAnimation.jset_instance)

(defun LinePathAnimation.jnew_0 ()
  (let ((this (make-instance 'LinePathAnimation)))
    (LinePathAnimation.jinit_0 this)
    this))

(defun LinePathAnimation.jinit_0 (this)
  this)

    
(defun LinePathAnimation.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LinePathAnimation.jstatic_instance)))))

    
(unless (fboundp 'jm_paint_4) (cl-defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paint_4 ((this LinePathAnimation) l_graphics l_point l_nextPoint l_tiledLayer)
  (let ()
    (cl-block jreturn
        (jm_drawLine_4 l_graphics (jm_getX_0 l_nextPoint) (jm_getY_0 l_nextPoint) (jm_getX_0 l_point) (jm_getY_0 l_point)))))


(JR.classPackage "LinePathAnimation" "org.allbinary.game.layer")

