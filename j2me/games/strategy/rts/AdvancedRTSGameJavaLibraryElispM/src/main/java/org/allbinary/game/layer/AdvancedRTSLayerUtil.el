;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(defclass AdvancedRTSLayerUtil (JObject)
  ())

(defvar AdvancedRTSLayerUtil.jcell_instance :jnone)
(defun AdvancedRTSLayerUtil.jstatic_instance ()
  (when (eq AdvancedRTSLayerUtil.jcell_instance :jnone) (setq AdvancedRTSLayerUtil.jcell_instance nil) (setq AdvancedRTSLayerUtil.jcell_instance (AdvancedRTSLayerUtil.jnew_0)))
  AdvancedRTSLayerUtil.jcell_instance)
(defun AdvancedRTSLayerUtil.jset_instance (value) (setq AdvancedRTSLayerUtil.jcell_instance value))
(gv-define-simple-setter AdvancedRTSLayerUtil.jstatic_instance AdvancedRTSLayerUtil.jset_instance)

(defun AdvancedRTSLayerUtil.jnew_0 ()
  (let ((this (make-instance 'AdvancedRTSLayerUtil)))
    (AdvancedRTSLayerUtil.jinit_0 this)
    this))

(defun AdvancedRTSLayerUtil.jinit_0 (this)
  this)

    
(defun AdvancedRTSLayerUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdvancedRTSLayerUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_createFakeRTSLayerHashtable_1) (cl-defgeneric jm_createFakeRTSLayerHashtable_1 (this p1)))
(cl-defmethod jm_createFakeRTSLayerHashtable_1 ((this AdvancedRTSLayerUtil) l_baseRaceTrackGeographicMap)
  (let (l_hashtable)
    (cl-block jreturn
        (setf l_hashtable (jm_createFakeRTSLayerHashtable_1 (RTSLayerUtil.jm_getInstance_0) l_baseRaceTrackGeographicMap))
        (jm_put_2 l_hashtable (WorkWaypoint.jstatic_ID) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 50))
        (cl-return-from jreturn l_hashtable))))


(JR.classPackage "AdvancedRTSLayerUtil" "org.allbinary.game.layer")

