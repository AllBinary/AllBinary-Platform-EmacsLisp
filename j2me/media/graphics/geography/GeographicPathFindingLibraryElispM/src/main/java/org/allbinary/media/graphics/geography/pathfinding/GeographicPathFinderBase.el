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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(defclass GeographicPathFinderBase (JObject)
  ((f_commonStrings :initform nil)))

(defvar GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE :jnone)
(defun GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE ()
  (when (eq GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE :jnone) (setq GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE nil) (setq GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE (GeographicPathFinderBase.jnew_0)))
  GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE)
(defun GeographicPathFinderBase.jset_NULL_GEOGRAPHIC_PATH_FINDER_BASE (value) (setq GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE value))
(gv-define-simple-setter GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE GeographicPathFinderBase.jset_NULL_GEOGRAPHIC_PATH_FINDER_BASE)

(defun GeographicPathFinderBase.jnew_0 ()
  (let ((this (make-instance 'GeographicPathFinderBase)))
    (GeographicPathFinderBase.jinit_0 this)
    this))

(defun GeographicPathFinderBase.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_searchTotalPath_3) (cl-defgeneric jm_searchTotalPath_3 (this p1 p2 p3)))
(cl-defmethod jm_searchTotalPath_3 ((this GeographicPathFinderBase) l_startPathFindingNodeList l_endPathFindingNodeList l_totalPaths)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_searchTotalPathN_4) (cl-defgeneric jm_searchTotalPathN_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_searchTotalPathN_4 ((this GeographicPathFinderBase) l_startPathFindingNodeList l_endPathFindingNodeList l_totalPaths l_multipassState)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "GeographicPathFinderBase" "org.allbinary.media.graphics.geography.pathfinding")

