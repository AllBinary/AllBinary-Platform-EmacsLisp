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

(defclass LinePathRelativeAnimation (LinePathAnimation)
  ())

(defvar LinePathRelativeAnimation.jcell_instanceC :jnone)
(defun LinePathRelativeAnimation.jstatic_instanceC ()
  (when (eq LinePathRelativeAnimation.jcell_instanceC :jnone) (setq LinePathRelativeAnimation.jcell_instanceC nil) (setq LinePathRelativeAnimation.jcell_instanceC (LinePathRelativeAnimation.jnew_0)))
  LinePathRelativeAnimation.jcell_instanceC)
(defun LinePathRelativeAnimation.jset_instanceC (value) (setq LinePathRelativeAnimation.jcell_instanceC value))
(gv-define-simple-setter LinePathRelativeAnimation.jstatic_instanceC LinePathRelativeAnimation.jset_instanceC)

(defun LinePathRelativeAnimation.jnew_0 ()
  (let ((this (make-instance 'LinePathRelativeAnimation)))
    (LinePathRelativeAnimation.jinit_0 this)
    this))

(defun LinePathRelativeAnimation.jinit_0 (this)
  (JR.superInit "LinePathAnimation" 0 this)
  this)

    
(defun LinePathRelativeAnimation.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LinePathRelativeAnimation.jstatic_instanceC)))))

    
(unless (fboundp 'jm_paint_4) (cl-defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paint_4 ((this LinePathRelativeAnimation) l_graphics l_point l_nextPoint l_tiledLayer)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics))) (and l_point (with-no-warnings (cl-next-method-p)) (cl-find-class 'GPoint) (not (JR.instanceOf l_point 'GPoint))) (and l_nextPoint (with-no-warnings (cl-next-method-p)) (cl-find-class 'GPoint) (not (JR.instanceOf l_nextPoint 'GPoint))) (and l_tiledLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'Layer) (not (JR.instanceOf l_tiledLayer 'Layer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawLine_4 l_graphics (JR.i32 (- (jm_getX_0 l_nextPoint) (jm_getXP_0 l_tiledLayer))) (JR.i32 (- (jm_getY_0 l_nextPoint) (jm_getYP_0 l_tiledLayer))) (JR.i32 (- (jm_getX_0 l_point) (jm_getXP_0 l_tiledLayer))) (JR.i32 (- (jm_getY_0 l_point) (jm_getYP_0 l_tiledLayer))))))))
(JR.inheritStatics "LinePathRelativeAnimation" "LinePathAnimation")


(JR.classPackage "LinePathRelativeAnimation" "org.allbinary.game.layer")

