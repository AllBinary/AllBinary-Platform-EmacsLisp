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
;;;; package org.allbinary.media.graphics.geography.map

(defclass GeographicMapCellPositionFactory (GeographicMapCellPositionBaseFactory)
  ((f_logUtil :initform nil)))

(defvar GeographicMapCellPositionFactory.jcell_hashtable :jnone)
(defun GeographicMapCellPositionFactory.jstatic_hashtable ()
  (when (eq GeographicMapCellPositionFactory.jcell_hashtable :jnone) (setq GeographicMapCellPositionFactory.jcell_hashtable nil) (setq GeographicMapCellPositionFactory.jcell_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))
  GeographicMapCellPositionFactory.jcell_hashtable)
(defun GeographicMapCellPositionFactory.jset_hashtable (value) (setq GeographicMapCellPositionFactory.jcell_hashtable value))
(gv-define-simple-setter GeographicMapCellPositionFactory.jstatic_hashtable GeographicMapCellPositionFactory.jset_hashtable)

(defun GeographicMapCellPositionFactory.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionFactory)))
    (GeographicMapCellPositionFactory.jinit_0 this)
    this))

(defun GeographicMapCellPositionFactory.jinit_0 (this)
  (JR.superInit "GeographicMapCellPositionBaseFactory" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this GeographicMapCellPositionFactory) l_geographicMapInterface)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let (l_commonStrings l_allBinaryTiledLayer l_geographicMapCellPositionFactoryCanBeNull)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_geographicMapCellPositionFactoryCanBeNull (jm_get_1 (GeographicMapCellPositionFactory.jstatic_hashtable) (jm_getDataId_0 l_allBinaryTiledLayer)))
        (if (null l_geographicMapCellPositionFactoryCanBeNull)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Creating GeographicMapCellPositionFactory for TileLayer: ") (jm_intValue_0 (jm_getDataId_0 l_allBinaryTiledLayer)))) this (slot-value l_commonStrings 'f_GET_INSTANCE))
            (setf l_geographicMapCellPositionFactoryCanBeNull (BasicGeographicMapCellPositionFactory.jnew_1 l_geographicMapInterface))
            (jm_put_2 (GeographicMapCellPositionFactory.jstatic_hashtable) (jm_getDataId_0 l_allBinaryTiledLayer) l_geographicMapCellPositionFactoryCanBeNull)
            (cl-return-from jreturn l_geographicMapCellPositionFactoryCanBeNull))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Reusing GeographicMapCellPositionFactory for TileLayer: ") (jm_intValue_0 (jm_getDataId_0 l_allBinaryTiledLayer)))) this (slot-value l_commonStrings 'f_GET_INSTANCE))
            (cl-return-from jreturn l_geographicMapCellPositionFactoryCanBeNull)))))))

    
(defun GeographicMapCellPositionFactory.jm_getHashtable_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GeographicMapCellPositionFactory.jstatic_hashtable)))))
(JR.inheritStatics "GeographicMapCellPositionFactory" "GeographicMapCellPositionBaseFactory")


(JR.classPackage "GeographicMapCellPositionFactory" "org.allbinary.media.graphics.geography.map")

