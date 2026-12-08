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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass PointsUtil (JObject)
  ())

(defvar PointsUtil.jcell_instance :jnone)
(defun PointsUtil.jstatic_instance ()
  (when (eq PointsUtil.jcell_instance :jnone) (setq PointsUtil.jcell_instance nil) (setq PointsUtil.jcell_instance (PointsUtil.jnew_0)))
  PointsUtil.jcell_instance)
(defun PointsUtil.jset_instance (value) (setq PointsUtil.jcell_instance value))
(gv-define-simple-setter PointsUtil.jstatic_instance PointsUtil.jset_instance)

(defun PointsUtil.jnew_0 ()
  (let ((this (make-instance 'PointsUtil)))
    (PointsUtil.jinit_0 this)
    this))

(defun PointsUtil.jinit_0 (this)
  this)

    
(defun PointsUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PointsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_doTransforms_3) (cl-defgeneric jm_doTransforms_3 (this p1 p2 p3)))
(cl-defmethod jm_doTransforms_3 ((this PointsUtil) l_pointVector l_angle l_fulcrumPoint)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getListAtAngle_4 (VectorRotationGenerator.jm_getInstance_0) (jm_getX_0 l_fulcrumPoint) (jm_getY_0 l_fulcrumPoint) l_pointVector (jm_getAt_1 (AngleFactory.jm_getInstance_0) (jm_intValue_0 l_angle)))))))


(JR.classPackage "PointsUtil" "org.allbinary.graphics.j2me.workarea.tools")

