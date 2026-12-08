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
;;;; package org.allbinary.view

(defclass ViewPositionBase (GPoint)
  ())

(defvar ViewPositionBase.jcell_NULL_VIEW_POSITION :jnone)
(defun ViewPositionBase.jstatic_NULL_VIEW_POSITION ()
  (when (eq ViewPositionBase.jcell_NULL_VIEW_POSITION :jnone) (setq ViewPositionBase.jcell_NULL_VIEW_POSITION nil) (setq ViewPositionBase.jcell_NULL_VIEW_POSITION (ViewPositionBase.jnew_3 0 0 0)))
  ViewPositionBase.jcell_NULL_VIEW_POSITION)
(defun ViewPositionBase.jset_NULL_VIEW_POSITION (value) (setq ViewPositionBase.jcell_NULL_VIEW_POSITION value))
(gv-define-simple-setter ViewPositionBase.jstatic_NULL_VIEW_POSITION ViewPositionBase.jset_NULL_VIEW_POSITION)

    
(defun ViewPositionBase.jnew_3 (l_x l_y l_z)
  (let ((this (make-instance 'ViewPositionBase)))
    (ViewPositionBase.jinit_3 this l_x l_y l_z)
    this))

(defun ViewPositionBase.jinit_3 (this l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GPoint" 3 this l_x l_y l_z) nil)))
  this)

    
(unless (fboundp 'jm_getX2_0) (cl-defgeneric jm_getX2_0 (this)))
(cl-defmethod jm_getX2_0 ((this ViewPositionBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getX_0 this)))))

    
(unless (fboundp 'jm_getY2_0) (cl-defgeneric jm_getY2_0 (this)))
(cl-defmethod jm_getY2_0 ((this ViewPositionBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getY_0 this)))))

    
(unless (fboundp 'jm_getZ2_0) (cl-defgeneric jm_getZ2_0 (this)))
(cl-defmethod jm_getZ2_0 ((this ViewPositionBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getZ_0 this)))))

    
(unless (fboundp 'jm_setAllbinaryLayer_1) (cl-defgeneric jm_setAllbinaryLayer_1 (this p1)))
(cl-defmethod jm_setAllbinaryLayer_1 ((this ViewPositionBase) l_allbinaryLayer)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "ViewPositionBase" "GPoint")


(JR.classPackage "ViewPositionBase" "org.allbinary.view")

