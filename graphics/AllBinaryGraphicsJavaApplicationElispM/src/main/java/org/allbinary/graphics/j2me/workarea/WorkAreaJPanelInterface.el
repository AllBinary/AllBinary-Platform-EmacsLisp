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
;;;; package org.allbinary.graphics.j2me.workarea

(defclass WorkAreaJPanelInterface (JObject)
  ())

(JR.registerInterfaces (quote WorkAreaJPanelInterface) (quote (KeyListener )))

(defun WorkAreaJPanelInterface.jnew_0 ()
  (let ((this (make-instance 'WorkAreaJPanelInterface)))
    (WorkAreaJPanelInterface.jinit_0 this)
    this))

(defun WorkAreaJPanelInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_deselect_0) (cl-defgeneric jm_deselect_0 (this)))
(cl-defmethod jm_deselect_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "deselect")))

    
(unless (fboundp 'jm_select_0) (cl-defgeneric jm_select_0 (this)))
(cl-defmethod jm_select_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "select")))

    
(unless (fboundp 'jm_changeZoom_1) (cl-defgeneric jm_changeZoom_1 (this p1)))
(cl-defmethod jm_changeZoom_1 ((this WorkAreaJPanelInterface) l_factor)
  (JR.throw (JR.newException "AbstractMethodError" "changeZoom")))

    
(unless (fboundp 'jm_explodeAll_0) (cl-defgeneric jm_explodeAll_0 (this)))
(cl-defmethod jm_explodeAll_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "explodeAll")))

    
(unless (fboundp 'jm_autoRotate_2) (cl-defgeneric jm_autoRotate_2 (this p1 p2)))
(cl-defmethod jm_autoRotate_2 ((this WorkAreaJPanelInterface) l_increments l_totalAngle)
  (JR.throw (JR.newException "AbstractMethodError" "autoRotate")))

    
(unless (fboundp 'jm_autoExplode_2) (cl-defgeneric jm_autoExplode_2 (this p1 p2)))
(cl-defmethod jm_autoExplode_2 ((this WorkAreaJPanelInterface) l_numberOfFrames l_explodeType)
  (JR.throw (JR.newException "AbstractMethodError" "autoExplode")))

    
(unless (fboundp 'jm_autoMirror_0) (cl-defgeneric jm_autoMirror_0 (this)))
(cl-defmethod jm_autoMirror_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "autoMirror")))

    
(unless (fboundp 'jm_play_0) (cl-defgeneric jm_play_0 (this)))
(cl-defmethod jm_play_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "play")))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "stop")))

    
(unless (fboundp 'jm_isPlaying_0) (cl-defgeneric jm_isPlaying_0 (this)))
(cl-defmethod jm_isPlaying_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isPlaying")))

    
(unless (fboundp 'jm_toDocument_0) (cl-defgeneric jm_toDocument_0 (this)))
(cl-defmethod jm_toDocument_0 ((this WorkAreaJPanelInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toDocument")))
(JR.inheritStatics "WorkAreaJPanelInterface" "KeyListener")


(JR.classPackage "WorkAreaJPanelInterface" "org.allbinary.graphics.j2me.workarea")

