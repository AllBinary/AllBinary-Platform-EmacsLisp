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
;;;; package org.allbinary.input.automation.osgi

(defclass DesktopBundle (JObject)
  ((f_bundle :initform nil)))

(defvar DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME :jnone)
(defun DesktopBundle.jstatic_DESKTOP_SYMBOLIC_NAME ()
  (when (eq DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME :jnone) (setq DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME nil) (setq DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME "org.knopflerfish.bundle.desktop"))
  DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME)
(defun DesktopBundle.jset_DESKTOP_SYMBOLIC_NAME (value) (setq DesktopBundle.jcell_DESKTOP_SYMBOLIC_NAME value))
(gv-define-simple-setter DesktopBundle.jstatic_DESKTOP_SYMBOLIC_NAME DesktopBundle.jset_DESKTOP_SYMBOLIC_NAME)

    
(defun DesktopBundle.jnew_0 ()
  (let ((this (make-instance 'DesktopBundle)))
    (DesktopBundle.jinit_0 this)
    this))

(defun DesktopBundle.jinit_0 (this)
    
  (let (l_bundleContext l_textJDialog l_bundleArray l_bundle l_symbolicName l_index)
    (cl-block jreturn
        (setf l_bundleContext (InputAutomationBundleActivator.jm_getBundleContext_0))
        (if (not (null l_bundleContext))
            (progn
            (setf l_bundleArray (jm_getBundles_0 l_bundleContext))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_bundleArray))
                    (cl-block jcontinue
                (setf l_bundle (aref l_bundleArray l_index))
                (setf l_symbolicName (jm_getSymbolicName_0 l_bundle))
                (if (= (JR.compareTo l_symbolicName (DesktopBundle.jstatic_DESKTOP_SYMBOLIC_NAME)) 0)
                    (progn
                    (setf (JR.lexicalField this 'f_bundle) l_bundle))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (setf l_textJDialog (BasicTextJDialog.jnew_1 "BundlContext is Null"))
            (jm_setVisible_1 l_textJDialog t)))))
  this)

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this DesktopBundle))
  (let ()
    (cl-block jreturn
        (jm_start_0 (JR.lexicalField this 'f_bundle)))))


(JR.classPackage "DesktopBundle" "org.allbinary.input.automation.osgi")

