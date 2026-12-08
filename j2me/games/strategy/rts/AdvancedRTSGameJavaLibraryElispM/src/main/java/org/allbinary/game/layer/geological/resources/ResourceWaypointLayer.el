;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.geological.resources

(defclass ResourceWaypointLayer (WaypointLayer)
  ())

    
(defun ResourceWaypointLayer.jnew_10 (l_remoteInfo l_parentLayer l_groupInterface l_rootName l_name l_animationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
  (let ((this (make-instance 'ResourceWaypointLayer)))
    (ResourceWaypointLayer.jinit_10 this l_remoteInfo l_parentLayer l_groupInterface l_rootName l_name l_animationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
    this))

(defun ResourceWaypointLayer.jinit_10 (this l_remoteInfo l_parentLayer l_groupInterface l_rootName l_name l_animationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "WaypointLayer" 10 this l_remoteInfo l_parentLayer l_groupInterface l_rootName l_name l_animationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y) nil)))
  this)

    
(unless (fboundp 'jm_createHudPaintable_0) (cl-defgeneric jm_createHudPaintable_0 (this)))
(cl-defmethod jm_createHudPaintable_0 ((this ResourceWaypointLayer))
  (let (l_rtsLayerHudPaintable)
    (cl-block jreturn
        (setf l_rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0))
        (jm_setBasicColorP_1 l_rtsLayerHudPaintable (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_allBinaryGameLayerManagerP)))
        (jm_setRtsLayer_1 l_rtsLayerHudPaintable this)
        (cl-return-from jreturn l_rtsLayerHudPaintable))))

    
(unless (fboundp 'jm_getHudPaintable_0) (cl-defgeneric jm_getHudPaintable_0 (this)))
(cl-defmethod jm_getHudPaintable_0 ((this ResourceWaypointLayer))
  (let (l_rtsLayerHudPaintable)
    (cl-block jreturn
        (setf l_rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0))
        (cl-return-from jreturn l_rtsLayerHudPaintable))))
(JR.inheritStatics "ResourceWaypointLayer" "WaypointLayer")


(JR.classPackage "ResourceWaypointLayer" "org.allbinary.game.layer.geological.resources")

