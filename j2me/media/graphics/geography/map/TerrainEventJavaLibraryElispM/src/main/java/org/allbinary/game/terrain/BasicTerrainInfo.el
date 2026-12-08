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
;;;; package org.allbinary.game.terrain

(defclass BasicTerrainInfo (JObject)
  ((f_angle :initform nil)))

(defvar BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO :jnone)
(defun BasicTerrainInfo.jstatic_NULL_BASIC_TERRAIN_INFO ()
  (when (eq BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO :jnone) (setq BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO nil) (setq BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO (BasicTerrainInfo.jnew_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_NOT_ANGLE))))
  BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO)
(defun BasicTerrainInfo.jset_NULL_BASIC_TERRAIN_INFO (value) (setq BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO value))
(gv-define-simple-setter BasicTerrainInfo.jstatic_NULL_BASIC_TERRAIN_INFO BasicTerrainInfo.jset_NULL_BASIC_TERRAIN_INFO)

    
(defun BasicTerrainInfo.jnew_1 (l_angle)
  (let ((this (make-instance 'BasicTerrainInfo)))
    (BasicTerrainInfo.jinit_1 this l_angle)
    this))

(defun BasicTerrainInfo.jinit_1 (this l_angle)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angle) l_angle)))
  this)

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this BasicTerrainInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angle)))))

    
(unless (fboundp 'jm_setAngle_1) (cl-defgeneric jm_setAngle_1 (this p1)))
(cl-defmethod jm_setAngle_1 ((this BasicTerrainInfo) l_angle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angle) l_angle))))


(JR.classPackage "BasicTerrainInfo" "org.allbinary.game.terrain")

