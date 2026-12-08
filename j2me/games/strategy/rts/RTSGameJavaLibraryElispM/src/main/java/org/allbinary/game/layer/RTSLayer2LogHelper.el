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

(defclass RTSLayer2LogHelper (JObject)
  ())

(defvar RTSLayer2LogHelper.jcell_instance :jnone)
(defun RTSLayer2LogHelper.jstatic_instance ()
  (when (eq RTSLayer2LogHelper.jcell_instance :jnone) (setq RTSLayer2LogHelper.jcell_instance nil) (setq RTSLayer2LogHelper.jcell_instance (RTSLayer2LogHelper.jnew_0)))
  RTSLayer2LogHelper.jcell_instance)
(defun RTSLayer2LogHelper.jset_instance (value) (setq RTSLayer2LogHelper.jcell_instance value))
(gv-define-simple-setter RTSLayer2LogHelper.jstatic_instance RTSLayer2LogHelper.jset_instance)

(defun RTSLayer2LogHelper.jnew_0 ()
  (let ((this (make-instance 'RTSLayer2LogHelper)))
    (RTSLayer2LogHelper.jinit_0 this)
    this))

(defun RTSLayer2LogHelper.jinit_0 (this)
  this)

    
(defun RTSLayer2LogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSLayer2LogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_steeringUp_1) (cl-defgeneric jm_steeringUp_1 (this p1)))
(cl-defmethod jm_steeringUp_1 ((this RTSLayer2LogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_steeringFireOrStop_1) (cl-defgeneric jm_steeringFireOrStop_1 (this p1)))
(cl-defmethod jm_steeringFireOrStop_1 ((this RTSLayer2LogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildingAbove_1) (cl-defgeneric jm_buildingAbove_1 (this p1)))
(cl-defmethod jm_buildingAbove_1 ((this RTSLayer2LogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildingChaseLeft_2) (cl-defgeneric jm_buildingChaseLeft_2 (this p1 p2)))
(cl-defmethod jm_buildingChaseLeft_2 ((this RTSLayer2LogHelper) l_pathFindingLayerInterface l_angle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildingChaseRight_2) (cl-defgeneric jm_buildingChaseRight_2 (this p1 p2)))
(cl-defmethod jm_buildingChaseRight_2 ((this RTSLayer2LogHelper) l_pathFindingLayerInterface l_angle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildingDown_1) (cl-defgeneric jm_buildingDown_1 (this p1)))
(cl-defmethod jm_buildingDown_1 ((this RTSLayer2LogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildingChaseDown_2) (cl-defgeneric jm_buildingChaseDown_2 (this p1 p2)))
(cl-defmethod jm_buildingChaseDown_2 ((this RTSLayer2LogHelper) l_pathFindingLayerInterface l_angle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildingChaseUp_2) (cl-defgeneric jm_buildingChaseUp_2 (this p1 p2)))
(cl-defmethod jm_buildingChaseUp_2 ((this RTSLayer2LogHelper) l_pathFindingLayerInterface l_angle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildingLeft_0) (cl-defgeneric jm_buildingLeft_0 (this)))
(cl-defmethod jm_buildingLeft_0 ((this RTSLayer2LogHelper))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildingRight_0) (cl-defgeneric jm_buildingRight_0 (this)))
(cl-defmethod jm_buildingRight_0 ((this RTSLayer2LogHelper))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "RTSLayer2LogHelper" "org.allbinary.game.layer")

