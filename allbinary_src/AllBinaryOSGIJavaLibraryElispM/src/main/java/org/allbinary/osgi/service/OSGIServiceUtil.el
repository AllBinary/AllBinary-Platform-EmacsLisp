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
;;;; package org.allbinary.osgi.service

(defclass OSGIServiceUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar OSGIServiceUtil.jcell_instance :jnone)
(defun OSGIServiceUtil.jstatic_instance ()
  (when (eq OSGIServiceUtil.jcell_instance :jnone) (setq OSGIServiceUtil.jcell_instance nil) (setq OSGIServiceUtil.jcell_instance (OSGIServiceUtil.jnew_0)))
  OSGIServiceUtil.jcell_instance)
(defun OSGIServiceUtil.jset_instance (value) (setq OSGIServiceUtil.jcell_instance value))
(gv-define-simple-setter OSGIServiceUtil.jstatic_instance OSGIServiceUtil.jset_instance)

    
(defun OSGIServiceUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OSGIServiceUtil.jstatic_instance)))))

    
(defun OSGIServiceUtil.jnew_0 ()
  (let ((this (make-instance 'OSGIServiceUtil)))
    (OSGIServiceUtil.jinit_0 this)
    this))

(defun OSGIServiceUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getServicesObjectVector_2) (cl-defgeneric jm_getServicesObjectVector_2 (this p1 p2)))
(cl-defmethod jm_getServicesObjectVector_2 ((this OSGIServiceUtil) l_bundleContext l_serviceReferences)
  (let (l_vector l_size l_serviceReference l_osgiServiceInterface l_index)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (if (not (null l_serviceReferences))
            (progn
            (setf l_size (length l_serviceReferences))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Service References: " (JR.str l_size)) this "getServicesObjectVector")
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_serviceReference (aref l_serviceReferences l_index))
                (if (not (null l_serviceReference))
                    (progn
                    (setf l_osgiServiceInterface (jm_getService_1 l_bundleContext l_serviceReference))
                    (if (null l_osgiServiceInterface)
                        (progn
                        (JR.throw (JR.newException "Exception" "No Service For Reference"))))
                    (jm_add_1 l_vector l_osgiServiceInterface))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_vector))))


(JR.classPackage "OSGIServiceUtil" "org.allbinary.osgi.service")

