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
;;;; package org.allbinary

;import org.allbinary.logic.communication.log.PreLogUtil;
(defclass AppletUtil (JObject)
  ())

(defvar AppletUtil.jcell_applet :jnone)
(defun AppletUtil.jstatic_applet ()
  (when (eq AppletUtil.jcell_applet :jnone) (setq AppletUtil.jcell_applet nil) (setq AppletUtil.jcell_applet nil))
  AppletUtil.jcell_applet)
(defun AppletUtil.jset_applet (value) (setq AppletUtil.jcell_applet value))
(gv-define-simple-setter AppletUtil.jstatic_applet AppletUtil.jset_applet)

    
(defun AppletUtil.jnew_0 ()
  (let ((this (make-instance 'AppletUtil)))
    (AppletUtil.jinit_0 this)
    this))

(defun AppletUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AppletUtil.jm_setApplet_0 ()
  (let ()
    (cl-block jreturn
        (setf (AppletUtil.jstatic_applet) t))))

    
(defun AppletUtil.jm_isAppletLoader_1 (l_anyType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AppletUtil.jstatic_applet)))))


(JR.classPackage "AppletUtil" "org.allbinary")

