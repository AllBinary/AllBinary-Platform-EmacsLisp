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

(defclass StaticPathGenerator (JObject)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)))

(JR.registerInterfaces (quote StaticPathGenerator) (quote (PathGeneratorInterface )))

    
(defun StaticPathGenerator.jnew_0 ()
  (let ((this (make-instance 'StaticPathGenerator)))
    (StaticPathGenerator.jinit_0 this)
    this))

(defun StaticPathGenerator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 "Using Static Path Finding" this (slot-value (CommonStrings.jm_getInstance_0) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this StaticPathGenerator) l_geographicMapInterface l_totalPaths)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2) (cl-defgeneric jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 (this p1 p2)))
(cl-defmethod jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 ((this StaticPathGenerator) l_geographicMapCellPositionFactory l_pathList)
  (let (l_list l_size l_basicGeographicMapCellPosition l_geographicMapCellPosition l_index)
    (cl-block jreturn
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 l_pathList))
        (setf l_basicGeographicMapCellPosition nil)
        (setf l_geographicMapCellPosition nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_basicGeographicMapCellPosition (jm_get_1 l_pathList l_index))
            (setf l_geographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory (jm_getColumn_0 l_basicGeographicMapCellPosition) (jm_getRow_0 l_basicGeographicMapCellPosition)))
            (jm_add_1 l_list l_geographicMapCellPosition))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_list))))

    
(unless (fboundp 'jm_createList_4) (cl-defgeneric jm_createList_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createList_4 ((this StaticPathGenerator) l_geographicMapInterface l_geographicMapCellHistory l_pathFindingInfo l_totalPaths)
  (let (l_commonStrings l_pathCacheFactory l_mapIdInteger l_list l_smallIntegerSingletonFactory l_geographicMapCellPositionFactory l_id l_basicList l_size l_pathList l_index)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_pathCacheFactory (PathCacheFactory.jm_getInstance_0))
            (setf l_mapIdInteger (jm_getDataId_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface)))
            (setf l_list (jm_getOrCreate_1 l_pathCacheFactory l_mapIdInteger))
            (if (eq l_list (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))
                (progn
                (setf l_list (BasicArrayListD.jnew_0))
                (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
                (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
                (setf l_id (JR.i32 (+ (slot-value (PathData.jm_getInstance_0) 'f_OFFSET) (jm_intValue_0 l_mapIdInteger))))
                (setf l_basicList (jm_getOrCreate_1 l_pathCacheFactory (jm_getAt_1 l_smallIntegerSingletonFactory l_id)))
                (setf l_size (jm_size_0 l_basicList))
                (setf l_pathList nil)
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_pathList (jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2 this l_geographicMapCellPositionFactory (jm_get_1 l_basicList l_index)))
                    (jm_add_1 l_list l_pathList))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (jm_add_2 l_pathCacheFactory l_mapIdInteger l_list)
                (jm_remove_1 l_pathCacheFactory (jm_getAt_1 l_smallIntegerSingletonFactory l_id))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Using Cached Path(s): ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_list))) this (slot-value l_commonStrings 'f_GET_INSTANCE))
            (cl-return-from jreturn l_list)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (cl-return-from jreturn (BasicArrayListD.jnew_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StaticPathGenerator" "PathGeneratorInterface")


(JR.classPackage "StaticPathGenerator" "org.allbinary.media.graphics.geography.pathfinding")

