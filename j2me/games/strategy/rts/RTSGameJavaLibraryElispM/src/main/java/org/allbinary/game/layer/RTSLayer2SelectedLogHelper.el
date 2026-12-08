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

(defclass RTSLayer2SelectedLogHelper (RTSLayer2LogHelper)
  ((f_logUtil :initform nil)
   (f_TRACK_TO_FIRE_OR_MOVE :initform nil)
   (f_BUILDING_CHASE :initform nil)))

(defvar RTSLayer2SelectedLogHelper.jcell_instanceC :jnone)
(defun RTSLayer2SelectedLogHelper.jstatic_instanceC ()
  (when (eq RTSLayer2SelectedLogHelper.jcell_instanceC :jnone) (setq RTSLayer2SelectedLogHelper.jcell_instanceC nil) (setq RTSLayer2SelectedLogHelper.jcell_instanceC (RTSLayer2SelectedLogHelper.jnew_0)))
  RTSLayer2SelectedLogHelper.jcell_instanceC)
(defun RTSLayer2SelectedLogHelper.jset_instanceC (value) (setq RTSLayer2SelectedLogHelper.jcell_instanceC value))
(gv-define-simple-setter RTSLayer2SelectedLogHelper.jstatic_instanceC RTSLayer2SelectedLogHelper.jset_instanceC)

(defun RTSLayer2SelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'RTSLayer2SelectedLogHelper)))
    (RTSLayer2SelectedLogHelper.jinit_0 this)
    this))

(defun RTSLayer2SelectedLogHelper.jinit_0 (this)
  (JR.superInit "RTSLayer2LogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_TRACK_TO_FIRE_OR_MOVE) "trackTo:fireOrMove")
    (setf (slot-value this 'f_BUILDING_CHASE) "buildingChase")
  this)

    
(defun RTSLayer2SelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSLayer2SelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_steeringUp_1) (cl-defgeneric jm_steeringUp_1 (this p1)))
(cl-defmethod jm_steeringUp_1 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " steering - Up")) this (JR.lexicalField this 'f_TRACK_TO_FIRE_OR_MOVE)))))

    
(unless (fboundp 'jm_steeringFireOrStop_1) (cl-defgeneric jm_steeringFireOrStop_1 (this p1)))
(cl-defmethod jm_steeringFireOrStop_1 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " steering - Fire/All Stop")) this (JR.lexicalField this 'f_TRACK_TO_FIRE_OR_MOVE)))))

    
(unless (fboundp 'jm_buildingAbove_1) (cl-defgeneric jm_buildingAbove_1 (this p1)))
(cl-defmethod jm_buildingAbove_1 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " Building Above")) this (JR.lexicalField this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingChaseLeft_2) (cl-defgeneric jm_buildingChaseLeft_2 (this p1 p2)))
(cl-defmethod jm_buildingChaseLeft_2 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface l_angle)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " steering - Going Left: ") l_angle)) this (JR.lexicalField this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingChaseRight_2) (cl-defgeneric jm_buildingChaseRight_2 (this p1 p2)))
(cl-defmethod jm_buildingChaseRight_2 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface l_angle)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " steering - Going Right: ") l_angle)) this (JR.lexicalField this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingDown_1) (cl-defgeneric jm_buildingDown_1 (this p1)))
(cl-defmethod jm_buildingDown_1 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " Building Below")) this (JR.lexicalField this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingChaseDown_2) (cl-defgeneric jm_buildingChaseDown_2 (this p1 p2)))
(cl-defmethod jm_buildingChaseDown_2 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface l_angle)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " steering - Going Down: ") l_angle)) this (JR.lexicalField this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingChaseUp_2) (cl-defgeneric jm_buildingChaseUp_2 (this p1 p2)))
(cl-defmethod jm_buildingChaseUp_2 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface l_angle)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " steering - Going Up: ") l_angle)) this (JR.lexicalField this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingLeft_1) (cl-defgeneric jm_buildingLeft_1 (this p1)))
(cl-defmethod jm_buildingLeft_1 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " Building Left")) this (JR.lexicalField this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingRight_1) (cl-defgeneric jm_buildingRight_1 (this p1)))
(cl-defmethod jm_buildingRight_1 ((this RTSLayer2SelectedLogHelper) l_pathFindingLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_pathFindingLayerInterface)) " Building Right")) this (JR.lexicalField this 'f_BUILDING_CHASE)))))
(JR.inheritStatics "RTSLayer2SelectedLogHelper" "RTSLayer2LogHelper")


(JR.classPackage "RTSLayer2SelectedLogHelper" "org.allbinary.game.layer")

